Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D45606A33C
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=jTmvV0Az;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jq/1k5JS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=car0BVi9
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 696B4602FC;
	Fri,  4 Dec 2026 20:46:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 696B4602FC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413597;
	bh=8vWCi/XtsvbeORqDQ30fyCkQAYzjDJ33pTteLf8BIe0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=jTmvV0AzdqoSThmIy5AKUIcSQV0iZC3wF795v71dgqybTpoYdc+AVCeLU3R9fm6/b
	 01U0U+BUBR2eAZzRkJNB9dyMX2rsRj+EKvEuuVARP99EDWGKGCSfUxGUMnK3Z+Ha7Z
	 u9YktP/lMYa4lAv0Ao8mhG2OifJs2EmnYgmd9vjA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8C696F89629; Fri,  4 Dec 2026 20:42:24 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1989AF806DF;
	Fri,  4 Dec 2026 20:42:24 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D90F0F80587; Fri,  4 Dec 2026 12:31:50 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383909;
	b=HKEFCTPUCaZvdmQIxVCXpmVczOrztMqCfu66CUiCUn+BG0vWKIbozV+mgTPRUD6L8idH
	 ZdDTroVOAJhmndL3ISHQxflNoO6NENspuVidnYbgcUKgXRZhuieywFAFQzTbyxbUwDc7B
	 6dDrta3zBL9QfwpCYfTA3LIve4heb1Teyn2fn4mg92yD8PoPGo6UMhEPxhJF3/z2QBT9F
	 PysS9rkToMAGcccPIGBOvbamiIkbYRRLFoEXXPDM8jpLBw4hu/yjv2I/JAqcP2YW8JfzW
	 QoRmGB4raGrD0vpgFEvCg+HipecJrJljioNq+1LtHyKFcyPro8h9x312stObQL73pdg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383909;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=8vWCi/XtsvbeORqDQ30fyCkQAYzjDJ33pTteLf8BIe0=;
	b=R0L/TLETLfRachnzUDLwxx8Vgliu+w40qyfVpKuRIobpzNrC4cu9jWSr9CsSm49Q/Tsm
	 TMvcmLTHl0zsl9s2nwos4rCgwIqrRKAwnTqDURc8WpXKS+iDghK1/5R35yvyXNHcnNY+k
	 Q+uPtlTMucDCBjN3QCm31330lfSRXJr/Q6LNBCvCvdUtm3Ir3EOkPA/nyipDbX2gjDDti
	 zeXMymncK9exoR1LRJP24JKnWt7rv5hZkrrGASSb1L7a/KsUkxZzNQVVQFYEmJqvyZ8Pk
	 EkghJi0KWGPSEczTdb9UmtPZdYpU3Lv/3pc7/AIcFba72L+mWaEruArKL5uXJn4z1Gg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="Jq/1k5JS";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=car0BVi9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 40EB0F80185
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 40EB0F80185
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Jq/1k5JS;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=car0BVi9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BJ8YE2472508
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2BsnskbOJs/
	edmjJFGtW2vIbXy5ZNKeYY+5+NLsFL0A=; b=Jq/1k5JSoOFd7SOmywBp+zyzQVt
	rCu89En/2k8PD1M9/kLH2IudPAv0JZjlbu+32X4ubhIvHJG28xpHJaR3cCuzX7NN
	kUs8YxhVDF8JcfC9S5igVH4w2dPfcmNfjuvOve0v7Fyu3w2Az41nRgt6Ifz+XlcD
	sfI6YcWa3tkgr/AVMnd0U6k1hrzjCtEGaWFpvJ88/Oqjhp5UJ+AFzv/FevvkObZd
	AN9XSjQSCU76vRDA8cKGS6j3Whr49kybm2iJMXMLBn8WqemMiLYxpG046EGh8Iuw
	oz5HVZYS+PYe6K8CfDJNMRKyrOHOEEot97PSuB7nfJDlb5oA0zA4qjT9NBQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs486-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:46 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-99e6e78e025so472000241.0
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383906; x=1796988706;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2BsnskbOJs/edmjJFGtW2vIbXy5ZNKeYY+5+NLsFL0A=;
        b=car0BVi90CRaNhFh8bal9rw2BLbu+5p4FpTmWsHJSIHPnCIeKAEQWuNlqXVTJHRqw+
         GsWLfIc18etOSNy/J2yqtrObD+G6bsvoKQMce4DXlmnDGpcc+Xf2vE/3FMLReRDm/W/j
         maboBeXXcL8jpLOfxa28yTSxGivqQbNHIx/069mEJ3n4W2kMwW0YXvZ+FU3Dk0NdhAV+
         wBlIFCjepWdk4H2mGgSadrpn4ksleiDOo3jPENN+9f69yF/jxBGNMHR8S69rAzLpk2rc
         41T63ujNYKj1oa/Vtxv9iVqY6NihMl7r5GiN+RRnSJ+KyFyTXS6aHkQmTq0keAHDodnU
         TTcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383906; x=1796988706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2BsnskbOJs/edmjJFGtW2vIbXy5ZNKeYY+5+NLsFL0A=;
        b=0W3JPPebZvkkIbIhsufvx9A9Oj9cUhkfB2a0r6VktOPcIuWZYzqgbFhJD5wP2y4B+M
         tYJWhiQQKDli03+tblg4yIq8Wz62kS8t3u9LNYR6Gim9yFnr4HXJdpnkzr/q6GmRwLt0
         gzRSiJ2nA1E+5A4Xy/1+y422AcZsiaEIPmW5WKyMwk96JOWUpt/lo8CuF41ZArZnAWay
         azZ3Qz1qK+dZJR5NHR0K+6MAK+QCSHD+pxG3SesLE+Q7+wZy9d/KBMBfrnywiM8PsoHu
         oKgiwFUtXvJnVgE9PmiecKDnd/p1GIRucL+2shTx7yxrEyg2iEiQ+dxQvRZDVLQqfvSE
         7QsA==
X-Forwarded-Encrypted: i=1;
 AL+hErGVbQgO6z6wHFA+gA1v9DDFYu4qhwOaAN816RPj9qmvYraVl0WH/gXDmTToUWvC+pP7zpkxMT0cKUjl@alsa-project.org
X-Gm-Message-State: APuU4Z+Fq8/iDdiSU44S43Nd0KutLopp4S0yjez3TjYWuoLcwph+AMIj
	lYkN437Zsskg1WM9FANOq8epu/4x7axaUJ67APfcQpMczMs/tvwqtzQ36/pP2WF900XkasQ/J97
	sygBR15HSF3EDSYnMybqQUmNSgAJLbaiYHGY8ID3uFimtf+JdD2OdyOUArQ70ZZVlYQ==
X-Gm-Gg: AZFdTZfR/huJ6Fv00bmPsuvlqhSws9Oc2pGT022dXcd14yswle0tFnE7cXqDIb5t2ka
	G10WhYhm/tZA/AS5WIOYqtcryErWTzpRp3nf6tW8JSViASgzrRHQ+r3pOCPVbHGdjd46lUYLhR4
	f2DQKo+kewczG5kA7InRnShyBLegN70QVKAtd7WusOBZgSWfs3mq1nsaS3e281P20RA1PYiVgUZ
	/ssTBSePyYuLgZTvNCJ7UYSWmkclh+JVnhC/+KAV2rPP31XH0BtsCVq6ylaOfAGdmWc3lQF3C+4
	mv43+MgIMx/qXZlxa8k/9sfkR2I1aOEtbNFJvo0LTriKovEeKPzHMnJ26m9EqHBxUrZGv9Z27I6
	5eHXSUJZ2u8HT9x0ZUlrIS/ngs4+mPcmk4wwVkEhaIhlEq1Ka9BYMwgqQgsIyy6k7
X-Received: by 2002:a05:6102:e07:b0:7ba:9a61:23eb with SMTP id
 ada2fe7eead31-7daec8b8073mr1194225137.37.1796383905597;
        Fri, 04 Dec 2026 03:31:45 -0800 (PST)
X-Received: by 2002:a05:6102:e07:b0:7ba:9a61:23eb with SMTP id
 ada2fe7eead31-7daec8b8073mr1194204137.37.1796383905107;
        Fri, 04 Dec 2026 03:31:45 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:44 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
 Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 15/24] ASoC: qcom: audioreach: send static cfg blobs to
 speaker protection modules
Date: Fri,  4 Dec 2026 11:30:51 +0000
Message-ID: <20261204113101.1141644-16-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a4a2 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=OAJap1ZGhMVArrtS6vMA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: FOyf_enqFUrLQUPaiWVuH0Ev836PVdsK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX1cFV1rG8wWHB
 sN/63Tb7pbtue0R7oZWf5XksVCohYd1hzEYSg5PrW0F6ccJT8nqHv8r6qtRqkr2pnHyvhzGqjTc
 tBDCtr+dqclhNNtRx14+8duXhNJIKpmaXWSP6Hkhja/DDebTpm//F1tctBYci1r7/jmkguH6ZFb
 ROXri5Ul5dJjYurCX9+4gZYUzjJzrxIHxpTBJDl07g/Vag3lFPSw4qm1Od4fCFwsmrYeDnAKXX/
 PydJyD5vcLZ9yr5N39kDyZSVY9FFky+9FLZMr/MrmYgMYWxR2jE5afsBsF+AE2SyQUjcWFFysYl
 XFs0azP8I7Kfwjkkc/ZS5zansaEcCBvJWiNNxbivlQAgY3gs54g3Ykd4+jHEPrfNcN+9NOfALwz
 BmvQDHDHvdJ8PvqIBQjiU8KG/BJ7GbNrSdGoVyccJCseVCgP1Hiu4BKfJfY/kqDJRmESirzkJhx
 XzUzLH+jgp/fI5Nn4UQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX/QQgSSZmnV74
 f2OZ7GsOkPM4VVyn22/awMM71iil0siL2TdBSbD32drKwuGQFyLngB2WIes+AZqQVEDrwbNd8iW
 5md3C0fpjWScCPzqf7xyFmJVt7l1eLg=
X-Proofpoint-GUID: FOyf_enqFUrLQUPaiWVuH0Ev836PVdsK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: MO4XZR2TQWJSKKHJQ52N3ZRE7H5LMILR
X-Message-ID-Hash: MO4XZR2TQWJSKKHJQ52N3ZRE7H5LMILR
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:26 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/MO4XZR2TQWJSKKHJQ52N3ZRE7H5LMILR/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection modules need tuning parameters from the topology
cfg blob, which is never sent to the DSP.

Send it once the module is configured, in small SET_CFG commands split
on parameter boundaries, with each payload padded to 8 bytes as the DSP
expects. Every record is checked against the end of the blob, and a
malformed blob is rejected. A blob not laid out as parameter records is
sent whole.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 139 ++++++++++++++++++++++++++++++
 1 file changed, 139 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 3555c97c2000..fd803d6ceccd 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1929,6 +1929,141 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	return rc;
 }
 
+/* Keep each SET_CFG small; a larger single parameter is sent on its own */
+#define AR_SP_CFG_MAX_CHUNK_BYTES	512
+
+static int audioreach_speaker_protection_send_chunk(struct q6apm_graph *graph,
+						    const char *tag,
+						    const void *data, int size,
+						    int chunk_idx)
+{
+	int rc;
+
+	struct gpr_pkt *pkt __free(kfree) = audioreach_alloc_apm_cmd_pkt(size, APM_CMD_SET_CFG, 0);
+	if (IS_ERR(pkt))
+		return PTR_ERR(pkt);
+
+	memcpy((void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE, data, size);
+
+	rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+	if (rc)
+		dev_err(graph->dev, "%s cfg blob: chunk %d (%d bytes) failed: %d\n",
+			tag, chunk_idx, size, rc);
+	else
+		dev_dbg(graph->dev, "%s cfg blob: chunk %d (%d bytes) sent\n",
+			tag, chunk_idx, size);
+
+	return rc;
+}
+
+/*
+ * Walk the parameter records of a cfg blob. Each starts with the module's
+ * instance id and a param_size, followed by its payload and optional zero
+ * padding; a parameter smaller than a word may come without a payload word.
+ * Each record is checked against the end of the blob. With @dst, the records
+ * are copied there with their payload padded to 8 bytes, as the DSP expects.
+ * Returns the packed size, or -EINVAL if the blob is malformed.
+ */
+static int audioreach_sp_cfg_walk(const u32 *word, u32 num_words, u32 iid,
+				  u32 first, u32 *next, u8 *dst, u32 max_bytes)
+{
+	u32 pos = first, bytes = 0;
+
+	while (pos < num_words) {
+		u32 param_size, payload_words, avail, rec_bytes;
+
+		if (word[pos] != iid || num_words - pos < 4)
+			return -EINVAL;
+
+		param_size = word[pos + 2];
+		avail = (num_words - pos - 4) * sizeof(u32);
+		if (param_size < sizeof(u32) && avail && word[pos + 4] == iid) {
+			payload_words = 0;
+		} else {
+			if (param_size > avail)
+				return -EINVAL;
+			payload_words = DIV_ROUND_UP(param_size, sizeof(u32));
+		}
+
+		rec_bytes = APM_MODULE_PARAM_DATA_SIZE + ALIGN(param_size, 8);
+		if (bytes && bytes + rec_bytes > max_bytes)
+			break;
+
+		if (dst) {
+			memcpy(dst + bytes, &word[pos], APM_MODULE_PARAM_DATA_SIZE);
+			memset(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, 0,
+			       rec_bytes - APM_MODULE_PARAM_DATA_SIZE);
+			memcpy(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, &word[pos + 4],
+			       min(param_size, payload_words * (u32)sizeof(u32)));
+		}
+		bytes += rec_bytes;
+
+		pos += 4 + payload_words;
+		while (pos < num_words && !word[pos])
+			pos++;
+	}
+
+	if (next)
+		*next = pos;
+	return bytes;
+}
+
+static int audioreach_speaker_protection_send_static_cfg(struct q6apm_graph *graph,
+							 const struct audioreach_module *module,
+							 const char *tag)
+{
+	u32 size, num_words, pos = 0;
+	const u32 *word;
+	int total, rc = 0, chunk = 0;
+
+	if (!module->data || !module->data->size)
+		return 0;
+
+	size = le32_to_cpu(module->data->size);
+	word = (const u32 *)module->data->data;
+	num_words = size / sizeof(u32);
+
+	/* Not laid out as parameter records, so send it as the topology built it */
+	if (size % sizeof(u32) || !num_words || word[0] != module->instance_id)
+		return audioreach_speaker_protection_send_chunk(graph, tag, word, size, 0);
+
+	total = audioreach_sp_cfg_walk(word, num_words, module->instance_id, 0,
+				       NULL, NULL, U32_MAX);
+	if (total < 0) {
+		dev_err(graph->dev, "%s cfg blob is malformed\n", tag);
+		return total;
+	}
+
+	u8 *packed __free(kfree) = kmalloc(total, GFP_KERNEL);
+	if (!packed)
+		return -ENOMEM;
+
+	while (pos < num_words && !rc) {
+		int bytes = audioreach_sp_cfg_walk(word, num_words, module->instance_id,
+						   pos, &pos, packed,
+						   AR_SP_CFG_MAX_CHUNK_BYTES);
+		if (bytes <= 0)
+			return bytes ? bytes : -EINVAL;
+
+		rc = audioreach_speaker_protection_send_chunk(graph, tag, packed, bytes,
+							      chunk++);
+	}
+
+	return rc;
+}
+
+static int audioreach_speaker_protection_static_cfg(struct q6apm_graph *graph,
+						    const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "SP");
+}
+
+static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph,
+						       const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
@@ -1982,6 +2117,8 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
 		rc = audioreach_speaker_protection(graph, module);
+		if (!rc)
+			rc = audioreach_speaker_protection_static_cfg(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
@@ -1989,6 +2126,8 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 	case MODULE_ID_SPEAKER_PROTECTION_VI:
 		rc = audioreach_speaker_protection_vi(graph, module, cfg,
 						      READ_ONCE(sp_operation_mode));
+		if (!rc)
+			rc = audioreach_speaker_protection_vi_static_cfg(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
-- 
2.53.0

