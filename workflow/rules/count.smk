rule count:
    input:
        bam = "results/hisat2/{sample}.sorted.bam",
        bai = "results/hisat2/{sample}.sorted.bam.bai",
        gtf = config["gtf_file"]
    output:
        counts  = "results/counts/{sample}.featureCounts.txt",
        summary = "results/counts/{sample}.featureCounts.txt.summary"
    threads: 4
    conda: "../envs/rnaseq_preprocess.yaml"
    shell:
        """
        featureCounts -p -t exon -g gene_id \
            -T {threads} \
            -a {input.gtf} \
            -o {output.counts} \
            {input.bam}
        """
