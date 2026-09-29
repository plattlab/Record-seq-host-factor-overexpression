# Minimal export of the source-selected in vivo module rows used in Figure 5C.
# No enrichment is refitted here. Full matching table is exported by notebook 14b.
x <- readr::read_tsv("reference/zinc/fgsea_ecoli_zinc/invivo_vs_invitro_gut_specific_gsea_matched_terms.tsv",show_col_types=FALSE)
x <- dplyr::filter(x,context=="in vivo")
# Stars are the two shared modules explicitly marked in the assembled manuscript.
x$shared_marker <- x$module %in% c("Zinc starvation / zinc import","Transition-metal homeostasis")
x$module <- factor(x$module,levels=rev(c("Zinc starvation / zinc import","Transition-metal homeostasis",
  "Aerobic respiration","Response to starvation","Fe-S / redox-linked metabolism","TCA cycle / respiratory remodeling",
  "Oxidative stress / peroxide response","Envelope / phage-shock / protein stress","Threonine / serine catabolism",
  "Amino-acid fermentation","Gluconate / galactitol utilization","Propionate / short-chain fatty acid metabolism",
  "Tryptophan / indole metabolism")))
stopifnot(nrow(x)==13,all(x$padj<0.05))
p <- ggplot2::ggplot(x,ggplot2::aes(NES,module))+
  ggplot2::geom_vline(xintercept=0,linewidth=.3)+
  ggplot2::geom_point(ggplot2::aes(size=-log10(padj),colour=direction))+
  ggplot2::geom_text(data=x[x$shared_marker,],ggplot2::aes(label="*"),nudge_x=.18,colour="red",show.legend=FALSE)+
  ggplot2::scale_colour_manual(values=c("control / zinc-replete"="#4F8DCE","zinc deprivation / low zinc"="#D7832F"))+
  ggplot2::labs(x="GSEA normalized enrichment score",y=NULL,size="-log10(padj)",colour=NULL)+ggplot2::theme_classic()
ggplot2::ggsave("results/zinc/figure5c_reference/Figure_5C.pdf",p,width=7,height=4.5)
readr::write_tsv(x,"results/zinc/figure5c_reference/Figure_5C_source_values.tsv")
