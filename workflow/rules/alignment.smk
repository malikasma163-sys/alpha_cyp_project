input_path = config["input_path"]

rule hisat2:
    input:
        r1 = expand("{path}/{{sample}}_1_filtered.fastq", path=input_path),
        r2 = expand("{path}/{{sample}}_2_filtered.fastq", path=input_path)
    output:
        bam     = "results/hisat2/{sample}.bam",
        summary = "results/hisat2/{sample}_summary.txt"
    params:
        index = config["genome_index"]
    threads: 4
    conda: "../envs/rnaseq_preprocess.yaml"
    shell:
        """
        hisat2 -p {threads} -x {params.index} \
               -1 {input.r1} -2 {input.r2} \
               --new-summary --summary-file {output.summary} \
               | samtools view -bS -o {output.bam}
        """

rule sort_bam:
    input:  "results/hisat2/{sample}.bam"
    output: "results/hisat2/{sample}.sorted.bam"
    threads: 4
    conda: "../envs/rnaseq_preprocess.yaml"
    shell:  "samtools sort -@ {threads} -o {output} {input}"

rule index_bam:
    input:  "results/hisat2/{sample}.sorted.bam"
    output: "results/hisat2/{sample}.sorted.bam.bai"
    conda: "../envs/rnaseq_preprocess.yaml"
    shell:  "samtools index {input}"
