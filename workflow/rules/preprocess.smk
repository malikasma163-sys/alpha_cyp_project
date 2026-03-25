input_path = config["input_path"]

rule fastqc:
    input:
        expand("{path}/{{sample}}_{{read}}_{{stage}}.fastq", path=input_path)
    output:
        html = "results/fastqc/{sample}_{read}_{stage}_fastqc.html",
        zip  = "results/fastqc/{sample}_{read}_{stage}_fastqc.zip"
    conda: "../envs/rnaseq_preprocess.yaml"
    shell:
        "fastqc {input} --outdir results/fastqc"

rule fastp:
    input:
        r1 = expand("{path}/{{sample}}_1_raw.fastq", path=input_path),
        r2 = expand("{path}/{{sample}}_2_raw.fastq", path=input_path)
    output:
        r1   = expand("{path}/{{sample}}_1_filtered.fastq", path=input_path),
        r2   = expand("{path}/{{sample}}_2_filtered.fastq", path=input_path),
        html = "results/fastp/{sample}_fastp.html",
        json = "results/fastp/{sample}_fastp.json"
    conda: "../envs/rnaseq_preprocess.yaml"
    shell:
        """
        fastp -i {input.r1} -I {input.r2} \
              -o {output.r1} -O {output.r2} \
              -h {output.html} -j {output.json} \
              --detect_adapter_for_pe --thread 4
        """
