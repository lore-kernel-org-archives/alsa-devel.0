Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E50F606A338
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Oj2zk4Tv;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RK3k6nts;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZ6/0dRU
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 38D5D60487;
	Wed,  2 Dec 2026 11:46:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 38D5D60487
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208429;
	bh=nWm/ahO/f0rAJm0hr8+IyeP8RsEwAPucXbZ/5mgOm3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Oj2zk4TvtnvRAdByH8wHGUyilQqvhb/0JjFslpBH/f/4MMJM3rgZ8wq/JJ0XECEd0
	 dX3nVhTNMG/DiuxA7QV/PQrCSSvmx3ZNC1GCJVlm+0Cvdb/WBMk0/4d6jDTEaNXGKw
	 G2Gg/gXwv77zbrHlWljYDrNb18TJcO3bjRjlsDyw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 94F88F896B4; Wed,  2 Dec 2026 11:36:59 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 78181F899B5;
	Wed,  2 Dec 2026 11:36:58 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 92882F80557; Mon, 30 Nov 2026 22:23:37 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073816;
	b=j2J0eumHVQST50sy4O60GFgeaSvgC+SDARWEVmx4GN/LhsXO2KV61YJvZJDmA6jKxbAg
	 AZXdoRmZQV1hz5xcE6TgnfiLQjMz2epK5k5uj+42JZ2dOctlximMcSAfm6+DSKtKYlvJc
	 P4rT/LVi1JOq99Li423NSHFp/8R5dWBD1P1JGcQ+377IKvJuvl4gw81pt8RGyJnc+mmYw
	 FgbXiuNfZHbCxLcdXE3bEYYAltuxQx7pN38f6GhW5rzgYVBYc2RrPAurtspLtJKnZ2RxU
	 hndxskFqPqa0rMA984TI1GLJdk4NRi1wh7XkjaFCUEIq7j9WcsRAnPX5pjP8Ie5bLUQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073816;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=nWm/ahO/f0rAJm0hr8+IyeP8RsEwAPucXbZ/5mgOm3g=;
	b=mrPlzXYWMXSa+GwxAxgr28TVTxpiNMITNeqBhG8Rn7pd4GvZelzWd+8BEmdeCmHTNtTU
	 br7oCvwPZCJVgj1unZ/U8aSOHM5MI+tp3WkPRuON+00Fstw38/fJGDLBAtyNUQyR6i7fF
	 V6IpjdCXsvDQ8j4MD+0+Ej73kiTaSQIJ3ori5J56mcu0pCmioQkm6SgZscaRviOcn+zgx
	 /tYFLUzpb8CzTnCsN5DwbKh2p6eCW6VMadVFCAwpduLY6ZqUpDSwkxeAG6npA2BpU6Fh+
	 f4ET5nu1o6w9vfGjf6xEULdyxtLxxrX3eSrAZ3N4ERhyF9VgYgX4TuZno38VGxnURfQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=RK3k6nts;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b="MZ6/0dRU";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A7D0BF8026A
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A7D0BF8026A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=RK3k6nts;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=MZ6/0dRU
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQIel4083113
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5z4Ablit6pC
	23zEnkKYSCYAF5WTDtAoAJVgPlJ6vnXE=; b=RK3k6ntsvSXf9fX/NESMwBvUykv
	04NsIMoSqCL7dtZnQkQyiSmbDzNdKpFoPxjhcBfFhiFiLea6FrviULfxTlCjDkkv
	a+6bOvb1Hksc75Fwyx1A6a5j7/76FBNQRT+g5gG1PILfHxPbVl9cGTa7gUYtUTPk
	AAD1L6eF1CRVruIU/SoBzax54RualGCrkgfxw3ygdCuvl9RscPK1augTb+/5NIb4
	7DQixrIl+cAl/Fhc7SI2FSrtlz1f3zYeF56wj0pqky0uISux+IqK7AlSzAy6mVdx
	IG9cJ2RHTfezJfME5eHZ93LMq7bewSdKAPla5W4pNK07GbIpucLt7Gt/jjA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98uda8jx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:32 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so2063773785a.2
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073812; x=1796678612;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5z4Ablit6pC23zEnkKYSCYAF5WTDtAoAJVgPlJ6vnXE=;
        b=MZ6/0dRUWLLOE3OEdgt2E1Jv4ONF+LBIRKoOPt411bAXUoEft5W/ssPcp2K386jeCa
         xcOlKDM1s7m0FGaV8NFMcIok14F/up2C7sExXZy7e/jNSG0XqcgfIO9TurCVct9IkGyH
         opvgRc3zU1pNOQuW9ee/RA+5FXjblTFrTjq6b0MzWiZQALajYkKsCJNHEfZsLdWwfcwr
         2t1Nzae/s4IjWHFvcFi9cQdfR88urnrBI5ZQl9B3hCIZoVCvSR8VV3oKn5Treycvk5ji
         HdDpGzjQhMAggiDjYT1ciKdibRUy+UHHTxFgqctoqmp5P+tlKQgVk8hWV198FXnCiJVl
         HCzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073812; x=1796678612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5z4Ablit6pC23zEnkKYSCYAF5WTDtAoAJVgPlJ6vnXE=;
        b=k9TyvuWSY0nszqz8ZwV14M0qykBvHP4APIJGtRAPUrlVaASfoP07OUC74XbKBVi+z8
         RD0IBMbb69tJ/hQRntClCksi1oteZxN+TDEzvXrWr8VJSHNFElarFM8T0iQurghSASAb
         aeaA/O2XLfctcqfcPvcPEv92HvJtN3T7wLzCZNINHtyxVm/N87bfFxeINeSntSp5ISYh
         NSR+2Qa3EP/hGWi6tBa1IkmuTfus1H3uUwk/eejA/d9qVlKVUsxHcBNLpV0sKJiRh9VB
         mk2Kp/8s5YzkSFkPN1sjv7PU1pUdTZB2vsMuHG/qGCfldG7uRpGbaDUQTeKT7BhaDxj4
         o4wQ==
X-Forwarded-Encrypted: i=1;
 AL+hErER2fE7ux93Yoy9nXA3G1BPjVnA09nUzZAet5U5yIwhQuOtbEr/Bit3HuchNIy3HtVhfdN+ilPXPHSO@alsa-project.org
X-Gm-Message-State: APuU4Z/eNWQXX7eMB/R6JazFtsnrTi2eWzZj48S7kCvAElhUuRcECZFZ
	1BfxK26JoCsDZYtXbQ4RgwMnOUNVK3g+iQj1fmDrZejXl616vkG7jI/iOL/6hh4VYpdrxKBTmZc
	/CBezCWk5tA82cY8byQRVfJSgvVWNLtBdPFpuBJqpTKhjyC05vosNp0sGXfnCvFmJUw==
X-Gm-Gg: AZFdTZdUMNtMQTILSEGHOjlerNcUpSsCXBdp9XtzqpT/IYZF2cs64btLF4mY+Wu2qQ8
	8/L+i7XMlUBzQJqCQiDuehx8ZzxP1jMi693YcQl3vzpclDNpn5Fslo9jVIb6y8Ppvx3i8LsS4mD
	h6hPF6ES5u1KfcT5/b+woNEcd/buQx1skTHxtk6wEF01Y4ZpDBT8yPW87OXpibrR+R3V7leq4WT
	YgH14Bx9t/xaZ4z6pZG/t4koTNjfXgM1LyMmAR+BRs6g3+mxZirb7unzVA50h9D9zfaD796GsRC
	ZsJtZZyu04wqYRTnTVFgADecmVe3JxIBcrmH4kUHMjDDz8EZLIZO+nUMPeoIQg5TBcmE+O6L6tv
	bWie0PqJHw/jLr7A8WBBjyIvA5mPqol0Uvy4l/jrvpICfb/cHuHSfp7+LsofjJSvv
X-Received: by 2002:a05:620a:46a9:b0:949:730b:53e9 with SMTP id
 af79cd13be357-949ba98d292mr6224022785a.31.1796073811587;
        Mon, 30 Nov 2026 13:23:31 -0800 (PST)
X-Received: by 2002:a05:620a:46a9:b0:949:730b:53e9 with SMTP id
 af79cd13be357-949ba98d292mr6224018685a.31.1796073811085;
        Mon, 30 Nov 2026 13:23:31 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:30 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>,
 Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 12/24] ASoC: qcom: audioreach: cache VI calibration results
 per speaker
Date: Mon, 30 Nov 2026 21:22:46 +0000
Message-ID: <20261130212258.7376-13-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX65Sy9Bh3E1S+
 yCbtT9QveDHJzjDv25ErN9Th42iqaVT1FbXiV5inB2IRBozudq8siJPTr7LaIs+T8vYAbQVUz22
 YFZU28nw5kdFMOlaSrW3GypmE5J4dnc=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0de954 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=9ZV4jQrK44SIZejVWmoA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX4FQFPwmq0jB/
 +RPW5Zn54E9zMbAg601HL6FtuovEJ1xgy1ulPZ6DAhpD8SK1bAAjf1pNsb9SRiV4G6++c3qSAMx
 qojV8VmDkp99PLSeA8yh3kfQxckUuG3hPZcXGdb+M2GLs7KaLA2yNeMOZXXMYLqsr2pa2cJWQvy
 neD27DAJEDNXitr1zyGzg2aC6xafZSR3ZoQJp65D5mNzcsp5H6FW2cwDh5RO9E6grWYccDcivy/
 CSQPZX/vQjwjrJo+RHPAhUXYsHqpBSbHTD7fMa2t4vXGI/uyz6oAYywaT4VZxc2XJVH3yVugOFs
 /8zI3LV55OBY/SEycXRwUc62Wpg/cv6MD7ZZ2/i+/xOqzwBkbfyM+KJchVWnoICFLm1n6bWEp2E
 9VCDYyhXTT27FpwV2ODOkhgHKVUeECs6aoCXkTK/al2tnXY1BYfWe9yEa/ITr00DjdtYNyl9OFc
 +7XI5mDZO/+VQIPLSkg==
X-Proofpoint-GUID: V4PV1lleBxwq_pvAHUCPFguDQfDLjw6R
X-Proofpoint-ORIG-GUID: V4PV1lleBxwq_pvAHUCPFguDQfDLjw6R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: SPBJSJ5WMTRX4ILVHQPBO7EHOKXZDQFT
X-Message-ID-Hash: SPBJSJ5WMTRX4ILVHQPBO7EHOKXZDQFT
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:34:21 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SPBJSJ5WMTRX4ILVHQPBO7EHOKXZDQFT/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The VI module reports EVENT_ID_VI_PER_SPKR_CALIBRATION every frame for
the whole run, which lets the earlier simple handler flood the log and
drop the measured resistance.

Keep a per-speaker cache (R0 and seen-states bitmap) protected by a
mutex, log each state once per speaker, and record the measured R0
once every speaker has reached a terminal state. Log R0 for a
successful speaker at info level and for a failed one as out of range.

The cache carries an explicit "armed" flag that is set at the start
of each configure of the VI module. The first event of a run clears
the previous result, so a graph prepared and stopped before the DSP
reports -- for example a sound server probing the PCM after a
calibration -- does not wipe a successful result. Turn the
pre-existing state names into an sp_vi_cali_state_name() helper and
add a Q24 formatter for the log output.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 134 +++++++++++++++++++++++++++++-
 1 file changed, 130 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index fbb9e3c4b84a..2b5c083b8ae5 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
 #include <sound/soc.h>
@@ -12,6 +13,25 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+enum sp_vi_cali_state {
+	SP_VI_CALI_IDLE,	/* Not calibrating */
+	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
+	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
+	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+};
+
+struct sp_vi_r0_result {
+	/* Set when a calibration run is armed, cleared when it ends */
+	bool armed;
+	enum sp_vi_cali_state state;
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	u32 seen_states[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0_result sp_vi_r0;
+static DEFINE_MUTEX(sp_vi_r0_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1462,16 +1482,112 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+static bool sp_vi_cali_state_is_failure(u32 state)
+{
+	return state == VI_CALIBRATION_STATE_FAILED ||
+	       state == VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT;
+}
+
+static bool sp_vi_cali_state_is_terminal(u32 state)
+{
+	return state == VI_CALIBRATION_STATE_SUCCESS ||
+	       sp_vi_cali_state_is_failure(state);
+}
+
+#define SP_VI_CALI_UNKNOWN_STATE_BIT	(VI_CALIBRATION_STATE_LOW_VI + 1)
+
+static const char *sp_vi_cali_state_name(u32 state)
+{
+	static const char * const names[] = {
+		[VI_CALIBRATION_STATE_INCORRECT_OP_MODE] = "not in calibration mode",
+		[VI_CALIBRATION_STATE_INACTIVE]		= "inactive",
+		[VI_CALIBRATION_STATE_WARMUP]		= "warming up",
+		[VI_CALIBRATION_STATE_INPROGRESS]	= "in progress",
+		[VI_CALIBRATION_STATE_SUCCESS]		= "success",
+		[VI_CALIBRATION_STATE_FAILED]		= "failed, R0/T0 out of range",
+		[VI_CALIBRATION_STATE_WAIT_FOR_VI]	= "waiting for V/I",
+		[VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT] = "failed, timed out waiting for V/I",
+		[VI_CALIBRATION_STATE_LOW_VI]		= "V/I level too low",
+	};
+
+	if (state >= ARRAY_SIZE(names) || !names[state])
+		return "unknown";
+
+	return names[state];
+}
+
+static int sp_vi_q24_to_int_frac(s32 val, int *frac)
+{
+	*frac = (int)(((s64)(val & 0xffffff) * 1000) >> 24);
+
+	return val >> 24;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
 {
+	bool decisive = true;
+	bool success = true;
 	unsigned int i;
+	u32 bit;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	if (!sp_vi_r0.armed)
+		return;
+
+	/* First event of this run: drop the previous result */
+	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states))) {
+		sp_vi_r0.state = SP_VI_CALI_RUNNING;
+		sp_vi_r0.num_ch = 0;
+		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
+	}
+
+	for (i = 0; i < num_ch; i++) {
+		u32 state = cali->cali_param[i].state;
 
-	/* Raised every frame; keep the per-event log at debug level */
-	for (i = 0; i < num_ch; i++)
-		dev_dbg(dev, "VI calibration channel %u: state %u\n",
-			i, cali->cali_param[i].state);
+		if (sp_vi_cali_state_is_failure(state))
+			success = false;
+		else if (!sp_vi_cali_state_is_terminal(state))
+			decisive = false;
+
+		bit = BIT(min_t(u32, state, SP_VI_CALI_UNKNOWN_STATE_BIT));
+		if (!(sp_vi_r0.seen_states[i] & bit)) {
+			sp_vi_r0.seen_states[i] |= bit;
+			dev_info(dev, "VI calibration channel %u: %s\n",
+				 i, sp_vi_cali_state_name(state));
+		}
+	}
+
+	if (!decisive)
+		return;
+
+	sp_vi_r0.armed = false;
+	sp_vi_r0.state = success ? SP_VI_CALI_SUCCESS : SP_VI_CALI_FAILED;
+	sp_vi_r0.num_ch = num_ch;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		if (cali->cali_param[i].state == VI_CALIBRATION_STATE_FAILED) {
+			r0_int = sp_vi_q24_to_int_frac(cali->cali_param[i].r0_cali_q24,
+						       &r0_frac);
+			dev_warn(dev, "VI calibration channel %u: R0 %d.%03d ohms out of range\n",
+				 i, r0_int, r0_frac);
+			continue;
+		}
+		if (sp_vi_cali_state_is_failure(cali->cali_param[i].state))
+			continue;
+
+		sp_vi_r0.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+
+		r0_int = sp_vi_q24_to_int_frac(sp_vi_r0.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "VI calibration channel %u: R0 %d.%03d ohms (Q24 %d)\n",
+			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
+	}
+
+	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 }
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
@@ -1511,6 +1627,14 @@ static int audioreach_register_events(struct q6apm_graph *graph,
 	return rc;
 }
 
+static void audioreach_arm_vi_calibration(void)
+{
+	guard(mutex)(&sp_vi_r0_lock);
+
+	sp_vi_r0.armed = true;
+	memset(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states));
+}
+
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
 					    const struct audioreach_module_config *mcfg)
@@ -1538,6 +1662,8 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
+	audioreach_arm_vi_calibration();
+
 	rc = audioreach_register_events(graph, module);
 	if (rc)
 		return rc;
-- 
2.53.0

