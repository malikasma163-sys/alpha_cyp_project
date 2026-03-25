rule multiqc:
    input:
        fastqc = expand("results/fastqc/{sample}_{read}_{stage}_fastqc.zip",
                        sample=config["samples"], read=["1","2"],
                        stage=["raw","filtered"]),
        fastp  = expand("results/fastp/{sample}_fastp.json",
                        sample=config["samples"]),
        hisat  = expand("results/hisat2/{sample}_summary.txt",
                        sample=config["samples"]),
        counts = expand("results/counts/{sample}.featureCounts.txt.summary",
                        sample=config["samples"])
    output:
        report = "results/multiqc/multiqc_report.html",
        outdir = directory("results/multiqc/")
    conda: "../envs/multiqc.yaml"
    params:
        extra = "--verbose"
    shell:
        """
        multiqc {params.extra} \
            --outdir {output.outdir} \
            --filename $(basename {output.report} .html) \
            {input.fastqc} {input.fastp} {input.hisat} {input.counts}
        """
