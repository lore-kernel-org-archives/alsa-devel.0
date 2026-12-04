Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35739606A681
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=K8qDG5Pl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lDpaa49Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEuvsIsK
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 4A19D60375;
	Fri,  4 Dec 2026 20:43:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 4A19D60375
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413443;
	bh=uucyrczCKW6tMfrXh4mJd26kYLGOONcmajbUzH+U6XM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=K8qDG5PlslPVf7bsyEDFjomaxKZmmbGp7tXhG7NwAiH+xpwRgA2fX4C9718TiTN67
	 IebYUvPpqSIKA+U845DmuhDZzGErSyBkRkjjRvITAhlwkBNZfNlCVGemM1Cosm6blA
	 ZInVXwRGJ5XQsX5+WdcJgjEGSKioWjLmoTJISgPI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 93653F80878; Fri,  4 Dec 2026 20:41:09 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8F822F80847;
	Fri,  4 Dec 2026 20:41:09 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7B0FEF805A0; Fri,  4 Dec 2026 12:31:37 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383895;
	b=qTKgBH/v1OeNBY5zcCm1EzEZZp1Z0YRMRj+baxwTi+6nVs8h4pFSKbvkfMU8UMEYqJjF
	 UCFAwniHNzM9luFM/s3qF89KZJHFfqiS5gaxz4Fp54ZxgOl3Rz5QaCrCSKKGqH8RwheJI
	 fdeXwO0gr57fzV6R6+qD1GijVMPEDLWG0OfknAogQkaZgZqxA4vSD1ragvzfHeWvQa7ZZ
	 wvaZmFuAb7fWZaJ9GQxG3tZZcaxe1dwab4vt8r3OpCJV06XZh7R//+ghII8zT9jYSia6f
	 O9yhgP3UA01twolnyeax8peqXxTfp5/OJtNSV3IXC5ZcPpZ4qi1OXgE/XfDJgc3HJWA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383895;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=uucyrczCKW6tMfrXh4mJd26kYLGOONcmajbUzH+U6XM=;
	b=LLjytOv0pzFCFdKZF48TMleI/neFe/ixjAYHORHQYiGVDpc2qt87i7OgQ1fOWEbsn0vp
	 WvVn5/qgp6M7nLkps7J+7hAqNaH2F5qaQp9k6O/YCPMDYlUwUa9mQwFthBeftzjvThp/E
	 bPvv3lNODV5A+VT7bOLfAuzoDl2FStzTiJsemx6Pe+n+R/sP7rsr5SJ3lPqtVFzLazDVo
	 xSHMJ3nYv83H/bZCsci+EW9OMT+In503URr1HFYGqUsAqBwLK0+k5JSPPfz/ipNQX6pv7
	 ugu2k2Ll074UrvU9qd0ZgUXcM/lfCmyN6WBgC4oXL3pN3hQ2yHDMQT8gNpdUjoXDpEQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=lDpaa49Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=dEuvsIsK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5FDB9F805ED
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5FDB9F805ED
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=lDpaa49Q;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=dEuvsIsK
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIDMN2861533
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Xr5LNAQfUIt
	4XSatuIcotleXbjgMyJwL05VMx5DsRcg=; b=lDpaa49QYEo5B7e7P5ldFyMHATo
	CofDrj5cmRddKzpueafE96fammPCrT5jT4SDX/ZUwwxV40FO79FM3I0de43M8AAq
	NqKqgN55CFz1heox8Ygp5pza8qAamjulazOcD0Ynj4rAaK9c3B1fj40iB5MAXoRC
	PbIBiuOiFg/3HOL3cVYXA3efPNPSM8X3NV+/kGAIrDgs9X72iJAvcqRuNsN8OH3z
	bZVi6xQTcMa4BilIcbzv/jhgymm5KmcZ8MAujWHVAD4Rdn/T5kuWLC+CYmNYaIox
	5xIhH4IfVGS56RWRr/wTVjTKSK/fwEZLs1OLWedhsqBwr5rIAfwfpOZ3ldg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qh4rc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:32 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7d899e4b4fbso242599137.2
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383892; x=1796988692;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xr5LNAQfUIt4XSatuIcotleXbjgMyJwL05VMx5DsRcg=;
        b=dEuvsIsKDBlSe+Yt4Y6LEP1wFv3H/DyNoyKuJMl4plv4jLFMqghlDT2FgfHE8c0VOZ
         RMgS2Alk6HILQrFUSpA+WzuA+T9hqEo0Tn/IX67/j+e/OY3IIaUg3NbY4PLWobC72M/U
         X2EQMyMyghNyB0i2swKS31osXlHT4AR3E2bEP6GaB2GtGYFSAuMrTdJsPitg4M9sqSdQ
         FThTEHlOQR2WaqMfQfvWvMyiva7CEdRCLzQwwqRVIL0GEu/gJmKEiJ99SamlZvf3CBxq
         UnwrKaCep3uqvBN5s68OAihSFrUEg1kzOl7HT2Im5sD/P0JmMWOrDOV9ZVG2NSACI5Dg
         2TLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383892; x=1796988692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xr5LNAQfUIt4XSatuIcotleXbjgMyJwL05VMx5DsRcg=;
        b=HKeoQPGiA+FYzgVuwZMj4d+w8CiDAIGKluWBhdvUVu1x8tLcSdKr8FqOVmvTGO7PIN
         RAcsPLEOpfevTO5HmQ1IEd32zUnR2lsK95ePLFu4YfVlQOXYAm+/Pe1u1/cf3YuNskvI
         e2VtJiIF+4mzTX/7Vqj5NxxcOv+zRbWclWrTJTq6GmqAgxKq0lUHKASBf+1hBkKyYboB
         IDF4J6ALDLP/t5DSalHk0B7pTbz7nz70sKiXYkQIB9wiKpE9NTc2YB268Zy2n9p/sUl5
         bw5GFQ4zQ5i+eWeXsYn4G/uuyE2q06fz7RqL7rm0KrkcxE5P4ogn1sjngw4xJbKXO9EI
         LLhQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHaweDvVW/9tx9krbp4fqRNwwsSO+PDgAyPYjHpZcF+WcBHkTz/YpBz79kI0LDIPqZVxuPBO2EM0ppg@alsa-project.org
X-Gm-Message-State: APuU4Z8kvzGggcgUzt55wa10/whSjuDm0rwBgETaChbR4o69ZXrwDRDf
	P624+9QgqnRlJaeu+XAr8C2/ysuyBXrnCZvC2BiwTZ5TyodpfRJ0PCZZjZ/UezgZmTaVe6EkRg+
	ijr+6lKHtKB1jKHiUcjh8x4ZU54f1C85u55Idj0Pu3jQ84TgyhUmksRdnKN7azEubwg==
X-Gm-Gg: AZFdTZfTbygk++qGs7XYH8EkIboKsWkuZWX5WKcxVr+UU0fV6LahVuJmOYmqbjJXKEW
	PEmX44+5NCz5CGAnVqME1Qlx+jxa03u4uP96WC4wIm7XVmqikAn/Y8WKrdmgbkvWUBHoxCqeW3F
	jUkICzG/YNWnJOnHyZ4qSwgdRlEc1ZcSnHikp3PkMrLc/cRcfvKpQT13aZpg8AZhSTZj6AnjnBr
	YEXAW/asUlfmxEsIe/w4moJPTtY0S7Ge8gUVnMJV9RNAVozaP7Fj1jkwWZeG1AgpgUINgPjKAvL
	zVlWJw4RFa/JJW+3PfQD7ydSuLG6YkPO+HT2VMfhUyCnfsU8cBa4FPYnmi+GbN00/S5xwNOxQ+F
	IZGsrVFEesnI5k6lTwq2NRzxNwGVh8S6m1sn2n65Kr6u/KsfxsrHzzXeLG/717fvE
X-Received: by 2002:a05:6102:3e8d:b0:7d6:a582:afb9 with SMTP id
 ada2fe7eead31-7daec830e11mr1041348137.32.1796383891633;
        Fri, 04 Dec 2026 03:31:31 -0800 (PST)
X-Received: by 2002:a05:6102:3e8d:b0:7d6:a582:afb9 with SMTP id
 ada2fe7eead31-7daec830e11mr1041327137.32.1796383891098;
        Fri, 04 Dec 2026 03:31:31 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:30 -0800 (PST)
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
Subject: [PATCH v5 06/24] ASoC: codecs: wsa884x: add VI sense capture DAI
Date: Fri,  4 Dec 2026 11:30:42 +0000
Message-ID: <20261204113101.1141644-7-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b12a494 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=mD6ITISG3cOiDhduhQgA:9 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX9/sOJI7+f1tL
 7D0odT3cXKDUMKUL37VJouOovmjevLoj46zbPRUPZcbSRFaQwhvu7Urk6twPf3AHKMG/p0Cuc9T
 M+jc+lktXZKyq2UXH9DUdtsT7Y9lX6Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXxsFc6ZDouVA4
 vQEpPN9EHY129VxqgRM0LmHvqucanP2V54lw/yYzkj1KaKaYesmY/9mzaUTGRrFXtECT2/Xyr+W
 CwH+7nCt02O3nhCrHgDdFxb1Zi4hVmIYUWAGhZDPrIa9DWWpOGHhlhZDBywW9oAzH89m64SkDSe
 xv+pL1Pj6PwC+EHpb1FPkgjenc+0rHe/h2wyXmWi4I5MfODblQqqRsxjoBAOoJVELUdO/3HciQe
 ib1MQKH3UCLJAs1X92NcLE7M/eYnGVt+5lJL6mOWgCkicHD02utElA5BERw+SPhTZ7dXIbap4RQ
 FGnGZAJoA/RJbHjccF6up/EMA2tjlBxdwtWxeeMzT0bDkev+wJKbH4H2jAHZOzfQmDlMAG3TkZX
 N5KMRBaIwu+RBdZzqxT4U8kgI+5R8vFgVty4ZBMUIG0gdZcB8DggD2kikzrJGZyz9ek0HAHvw00
 Suu1qPmoLD6hMMG9Nbw==
X-Proofpoint-GUID: 2EaNxdCaAfHmFadoK6ECYcAudlgEN3Lv
X-Proofpoint-ORIG-GUID: 2EaNxdCaAfHmFadoK6ECYcAudlgEN3Lv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: CQWGISW32CYRZ3RNTOMM5UNIQZEZAVT5
X-Message-ID-Hash: CQWGISW32CYRZ3RNTOMM5UNIQZEZAVT5
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:14 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CQWGISW32CYRZ3RNTOMM5UNIQZEZAVT5/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The VI sense port carries the voltage and current sense data that DSP
speaker protection needs, but it is described as a sink port next to
the playback ports and has no DAI, so nothing can capture from it.

Make it a source port with its own capture DAI, ops and stream runtime,
and leave it out of the playback port list. sdw_get_slave_dpn_prop()
searches the sink port properties by count, so pack that array densely
now that VI sense is no longer in it.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/codecs/wsa884x.c | 97 ++++++++++++++++++++++++++++++++------
 1 file changed, 82 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index f58ce92c46d4..abf9d88ec7a8 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -732,8 +732,11 @@ struct wsa884x_priv {
 	struct regulator_bulk_data supplies[WSA884X_SUPPLIES_NUM];
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA884X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA884X_MAX_SWR_PORTS];
@@ -822,8 +825,8 @@ enum wsa884x_mode {
 static const struct soc_enum wsa884x_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa884x_dev_mode_text), wsa884x_dev_mode_text);
 
-static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
-	[WSA884X_PORT_DAC] = {
+static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS - 1] = {
+	{
 		.num = WSA884X_PORT_DAC + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -831,7 +834,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_COMP] = {
+	{
 		.num = WSA884X_PORT_COMP + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -839,7 +842,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_BOOST] = {
+	{
 		.num = WSA884X_PORT_BOOST + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -847,7 +850,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_PBR] = {
+	{
 		.num = WSA884X_PORT_PBR + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -855,22 +858,25 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_VISENSE] = {
-		.num = WSA884X_PORT_VISENSE + 1,
+	{
+		.num = WSA884X_PORT_CPS + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 2,
+		.max_ch = 1,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	},
-	[WSA884X_PORT_CPS] = {
-		.num = WSA884X_PORT_CPS + 1,
+	}
+};
+
+static struct sdw_dpn_prop wsa884x_src_dpn_prop[] = {
+	{
+		.num = WSA884X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 1,
+		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
@@ -892,6 +898,7 @@ static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
 	},
 	[WSA884X_PORT_VISENSE] = {
 		.num = WSA884X_PORT_VISENSE + 1,
+		/* V and I sense pair */
 		.ch_mask = 0x3,
 	},
 	[WSA884X_PORT_CPS] = {
@@ -1767,6 +1774,29 @@ static const struct snd_soc_component_driver wsa884x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa884x_audio_map),
 };
 
+static int wsa884x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+	unsigned int num_ports = 0;
+
+	wsa884x->vi_sconfig.frame_rate = params_rate(params);
+	wsa884x->vi_sconfig.ch_count = 2;
+	wsa884x->vi_sconfig.bps = 1;
+	wsa884x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa884x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	if (wsa884x->port_enable[WSA884X_PORT_VISENSE]) {
+		wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
+		num_ports = 1;
+	}
+
+	return sdw_stream_add_slave(wsa884x->slave, &wsa884x->vi_sconfig,
+				    &wsa884x->vi_port_config, num_ports,
+				    wsa884x->vi_sruntime);
+}
+
 static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1776,6 +1806,9 @@ static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa884x->active_ports = 0;
 	for (i = 0; i < WSA884X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA884X_PORT_VISENSE)
+			continue;
 		if (!wsa884x->port_enable[i])
 			continue;
 
@@ -1800,6 +1833,16 @@ static int wsa884x_hw_free(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static int wsa884x_vi_hw_free(struct snd_pcm_substream *substream,
+			      struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+
+	sdw_stream_remove_slave(wsa884x->slave, wsa884x->vi_sruntime);
+
+	return 0;
+}
+
 static int wsa884x_mute_stream(struct snd_soc_dai *dai, int mute, int stream)
 {
 	struct snd_soc_component *component = dai->component;
@@ -1829,11 +1872,20 @@ static int wsa884x_set_stream(struct snd_soc_dai *dai,
 {
 	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
 
-	wsa884x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa884x->vi_sruntime = stream;
+	else
+		wsa884x->sruntime = stream;
 
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa884x_vi_dai_ops = {
+	.hw_params = wsa884x_vi_hw_params,
+	.hw_free = wsa884x_vi_hw_free,
+	.set_stream = wsa884x_set_stream,
+};
+
 static const struct snd_soc_dai_ops wsa884x_dai_ops = {
 	.hw_params = wsa884x_hw_params,
 	.hw_free = wsa884x_hw_free,
@@ -1856,6 +1908,19 @@ static struct snd_soc_dai_driver wsa884x_dais[] = {
 		},
 		.ops = &wsa884x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA884X_RATES | WSA884X_FRAC_RATES,
+			.formats = WSA884X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 384000,
+			.channels_min = 1,
+			.channels_max = 2,
+		},
+		.ops = &wsa884x_vi_dai_ops,
+	},
 };
 
 static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
@@ -2091,9 +2156,11 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 					WSA884X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0) & ~BIT(WSA884X_PORT_VISENSE);
+	pdev->prop.source_ports = BIT(WSA884X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa884x_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa884x_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa884x_reset_deassert(wsa884x);
-- 
2.53.0

