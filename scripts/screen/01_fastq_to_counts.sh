#!/bin/bash
# Original workflow supplied by Masha Cherepkova; repository integration by Tanmay Tanna.
#SBATCH --job-name=b2align_counts
#SBATCH --output=%x_%j.out
#SBATCH --error=%x_%j.err
#SBATCH --time=48:00:00
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#
# FASTQ -> sgRNA count table -> merged count table (generic version)
#
# Per sample:  cutadapt trimming -> bowtie2 alignment -> sgRNA counts (+1 pseudocount per sgRNA)
# Then:        merge all per-sample count files in counts.all/ into merged_gRNA_counts.txt
#
# Usage (one run per sample; the merge step re-runs over all samples finished so far):
#   sbatch 01_fastq_to_counts.sh <sample.fastq.gz> <outputfolder> <samplename>
#   ./01_fastq_to_counts.sh      <sample.fastq.gz> <outputfolder> <samplename>
# Merge only (no alignment), e.g. after all samples are done:
#   ./01_fastq_to_counts.sh merge
#
# Settings (override with environment variables, e.g. GENOME_DIR=/path ./01_...sh ...):
#   GENOME_DIR   folder containing <GENOME>/<GENOME>.*.bt2 and <GENOME>/pseudoCounts.unique.txt
#   GENOME       bowtie2 index / folder name (default: EcoWG1_reference)
#   CUT5, CUT3   adapters flanking the spacer (default: TAATACTAGT / GTTTTAGAG)
#   MIN_LENGTH   minimum read length after trimming (default: 19)
#   MIN_COUNT    keep gRNAs with >= MIN_COUNT reads in at least one sample (default: 0 = keep all)
#   MERGED_OUT   merged table file name (default: merged_gRNA_counts.txt)
#
# Requires: cutadapt (>= 2.1), bowtie2. Load them via your cluster modules or conda.

set -euo pipefail

GENOME_DIR=${GENOME_DIR:-$HOME/resources/genomes}
GENOME=${GENOME:-EcoWG1_reference}
CUT5=${CUT5:-TAATACTAGT}
CUT3=${CUT3:-GTTTTAGAG}
MIN_LENGTH=${MIN_LENGTH:-19}
MIN_COUNT=${MIN_COUNT:-0}
MERGED_OUT=${MERGED_OUT:-merged_gRNA_counts.txt}
THREADS=${SLURM_CPUS_PER_TASK:-${THREADS:-1}}

#### Merge per-sample count files (counts.all/*.sgrna.count.txt) into one table ####
# Columns: gRNA, gene, one column per sample (named after the sample). Missing = 0.
# gRNAs are renamed <gene>_gRNA<n> (n = running number within each gene, in count-file order);
# the gene is the part of the ID before the first "_". Kept if >= MIN_COUNT in at least one sample.
merge_counts() {
    local files=()
    while IFS= read -r f; do files+=("$f"); done < <(ls counts.all/*.sgrna.count.txt | sort -V)
    awk -v min="$MIN_COUNT" '
        FNR==1 { f++; name=FILENAME; sub(".*/","",name); sub("\\.sgrna\\.count\\.txt$","",name); samples[f]=name }
        { id=$2; if (!(id in seen)) { seen[id]=1; order[++n]=id }; cnt[id,f]=$1 }
        END {
            printf "gRNA\tgene"; for (i=1;i<=f;i++) printf "\t%s", samples[i]; printf "\n"
            for (r=1;r<=n;r++) {
                id=order[r]; keep=0; line=""
                for (i=1;i<=f;i++) { v=((id,i) in cnt)?cnt[id,i]:0; if (v>=min) keep=1; line=line "\t" v }
                gene=id; sub(/_.*/,"",gene); k[gene]++
                if (keep) print gene "_gRNA" k[gene] "\t" gene line
            }
        }' "${files[@]}" > "$MERGED_OUT"
    echo "merged ${#files[@]} samples -> $MERGED_OUT"
}

if [ "${1:-}" = "merge" ]; then merge_counts; exit 0; fi

samplefastq=${1:?usage: $0 <sample.fastq.gz> <outputfolder> <samplename> | merge}
outputfolder=${2:?missing outputfolder}
samplename=${3:?missing samplename}

mkdir -p "$outputfolder"/{trimmed5,trimmed3,counts,b2alignment,b2unaligned,stats} counts.all stats.all

#### 1) Adapter trimming ####
cutadapt -j "$THREADS" -g "$CUT5" -e 0.3 "$samplefastq" \
    -o "$outputfolder/trimmed5/$samplename.readstrimmed5.fastq" \
    --minimum-length "$MIN_LENGTH" --discard-untrimmed > /dev/null
cutadapt -j "$THREADS" -a "$CUT3" -e 0.3 "$outputfolder/trimmed5/$samplename.readstrimmed5.fastq" \
    -o "$outputfolder/trimmed3/$samplename.readstrimmed.fastq" \
    --minimum-length "$MIN_LENGTH" --discard-untrimmed > /dev/null

#### 2) Bowtie2 alignment (end-to-end, forward strand only) ####
bowtie2 -x "$GENOME_DIR/$GENOME/$GENOME" \
    -U "$outputfolder/trimmed3/$samplename.readstrimmed.fastq" \
    -p "$THREADS" --quiet --norc \
    --un "$outputfolder/b2unaligned/$samplename.readstrimmed.unaligned.fastq" \
    --no-unal --no-hd -S "$outputfolder/b2alignment/$samplename.alignment.txt"

#### 3) Count table with pseudocount of 1 per sgRNA ####
cut -f3 "$outputfolder/b2alignment/$samplename.alignment.txt" | \
    cat - "$GENOME_DIR/$GENOME/pseudoCounts.unique.txt" | sort | uniq -c \
    > "$outputfolder/counts/$samplename.sgrna.count.txt"
cp "$outputfolder/counts/$samplename.sgrna.count.txt" counts.all/

#### 4) Alignment statistics ####
raw=$(( $(wc -l < <(zcat -f "$samplefastq")) / 4 ))
t5=$(( $(wc -l < "$outputfolder/trimmed5/$samplename.readstrimmed5.fastq") / 4 ))
t3=$(( $(wc -l < "$outputfolder/trimmed3/$samplename.readstrimmed.fastq") / 4 ))
aln=$(wc -l < "$outputfolder/b2alignment/$samplename.alignment.txt")
printf "samplename\tlibrary\tnumberFastqRawReads\tnumberFastq5Reads\tnumberFastq3Reads\tnumberAlignments\n" \
    > "$outputfolder/stats/00000header.spacer.stats.txt"
printf "%s\t%s\t%s\t%s\t%s\t%s\n" "$samplename" "$GENOME" "$raw" "$t5" "$t3" "$aln" \
    > "$outputfolder/stats/$samplename.spacer.stats.txt"
cp "$outputfolder/stats/$samplename.spacer.stats.txt" stats.all/

#### 5) Merge all samples finished so far -> merged_gRNA_counts.txt ####
merge_counts

echo "success!"
