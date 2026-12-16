Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3D2606A321
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=nSfEjFV9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CE1xhZJX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YeOgRcIP
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 430266026E;
	Wed, 16 Dec 2026 18:12:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 430266026E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797441142;
	bh=C5XJ6TGA45dQ7Hnxc78cXSJLiV/JjfOQfhMGd8RE3/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=nSfEjFV9dSXJviBL4FDzc1DLGyPeMXp76dYRFmFH8MVI3KrZn3hMVLXAZd8XGiOb3
	 foSQIZevXGRzuFNWO/ff0UpLKJuHwP77FK30jtDs3maWiPxjlyfUGJ7dDIGIYus9DG
	 vXhJAYoKebtjpkYEbFfv58wO3idmau/PJA1xTs6k=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 379F1F899D6; Wed, 16 Dec 2026 18:04:35 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 12169F8993C;
	Wed, 16 Dec 2026 18:04:35 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 08180F804B2; Wed, 16 Dec 2026 09:04:26 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408265;
	b=Ynj1EIzIfP309L5DQuDg0g+xVB5dsMlsOyA6hSaPfpozcxWeoGE2BaIaPmvPiXlu/9x5
	 +gv8nvOdscoSYjqupqEhnzbi+oQOq4kLNt6USlIg2DwDQMvq8Z7nUBAtHbhpePXyIm/XH
	 /VBNRfbCxQb+BsGQw47phgov4Lkpd/nPNhX5iFEb8Wp/bRDd9HyN7dmnBNQpE9bKbv/VF
	 +CHj4TsMcSRvbc/dDv1UpsV3QcJhqc6bzL2q4yW21IXSSKxzWFpfb6Mveov76O9zs2eFf
	 wd2DW85s33VsqgReqx6S1Lz9FQckosS8I7FqOnP/jLiFcTL8EDsIxRrMB2OhhlhdN5w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408265;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=C5XJ6TGA45dQ7Hnxc78cXSJLiV/JjfOQfhMGd8RE3/U=;
	b=bQc7gKL81vaPp9+oE3ZOylEdwKPxlWR6dXnADIWihJaOcPiu8snMPt/GShS3UBl5Ei4U
	 YYfSMOr1tynE/CzrYcggEWbeC88Hdr0eyT0Vko/+WOl+1OFDbOk2suPuuiJcnXRvi7e4l
	 TZCKQWYIxpZ28YdP3lokQRijYZoXEI48J1OhVvR7zyVxQeDLh9orBbL8NeC4yeStKG2+z
	 o5NZnjvQdqQwCjpdB9k2Z3Yd3PFqeMiuyNn4MljsKjTtxTsjKE8baPj5u6mpu+ACXHutF
	 8SHmrBjMLB8JgK6eJcOIkSCfj9erGadJvADow5GQXE1f6v+cy2QX3h28QJXw0SeCeLA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=CE1xhZJX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=YeOgRcIP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id E1E37F8012B
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz E1E37F8012B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=CE1xhZJX;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=YeOgRcIP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7lmgC2025839
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=CE1xhZJX1n92xjjc9X1hxT832+b
	+tIW3cLf0CrWhwERttUUm1rt/A2hytloNrL5+MT8GQ7g7QS7BL7iz1T8QQeI2ptS
	JzY5srdeFuHzMpmBwdM3zlU/meCq6Zl6//CWVqXeyIVloer9py8GnngvLKj1w0zv
	EcHmQK5mnF3UuLwURu5q0O2g2rQIhd4al01nzadVBVZjCB9MHPsxsSMRQqI6vWBv
	aGNGWG1ISjSnQbvbhJHaBTyW7O7LC6EoOiZKUwaSD+pAAr6mpUIUYZSoMq20Y3Fo
	S6STqqdvWo/fi5cFIypfQhtdsmHyVUxGQgnVLEpfLM49DfHfsEM7gZOVx1Q==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4bb83-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:21 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id
 71dfb90a1353d-5f01d5f4d19so702121e0c.3
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408260; x=1798013060;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=YeOgRcIPZCzKIKamvP9KYKghzrbuLi1PFwKrsIj6pu+Zo0TTFH5zpFMv4xM2Hzb8Jt
         y7AscrvLbTPM7Vhrirl2mFs5wB+opqNqmtzbwl7cJ351Ni/JYbm4B9+sz7BW3FkXTN6u
         gf8uhFNcBXokyhnN6W9+DViBLr8lr6Tp2C/50uTJgmvD2SECSozEiAf6JpGmFmhYlePm
         mEJL/cxMw1UL6QOiYInvVq6sHRlNVeKNNf9Byx+CfEts5siuQ6hRzke1vBDegS9UXIUs
         z5rKHPVM5QGC26nSd6eLfHWmO1Hq+5BjnTQkVicLKvi0JOWpethcY4ydxPjgpypeKABy
         +TZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408260; x=1798013060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=QAYNqeh7F6oWHC638FFHkrhmpniN8Kat2NZhKT6lalj4YK/mFuot8tw6K29fzHiqPF
         TQFTeGkOwgg3OuF5ay/tBFOFsRNd0xvwGNwBye5VWBIOewAQFt2QQ3oz8Qp1KYKhBJr5
         P7EuV5yp8eImom0hRm4fikSbjI+0IDJY4CaYR/yfC0JIchcsnXcVvQfbIauRO6KQ7RVp
         ClI7rgrtA7sejkCdj7hfJy/bpX0RgdpXt0DaRSEQ7ZfJRx5Q0hiPZkGnVsGAmy917al3
         pFsAWUrSkOf2N+yvBy0wEc/FQ48BvvpbbR1BfJc59gUrwVXR1sj+dQY+kLd6rBtc3rE6
         soIg==
X-Forwarded-Encrypted: i=1;
 AL+hErGn5HUQ4MF+CvnlwEFFL4Rh0bq9FGRLMSnwltmILrwMhIGMQq8l+MfPzSwu6CSDVr6z2P/i6kNvu+Xn@alsa-project.org
X-Gm-Message-State: AB4q+uFQJgicAgWYPwmUWOF6H3hFABdsA+X0HemTM7rbvk/0ClV23JO3
	Ehiomm9yLY63pYR3llXuupoB8pSMOaxVgJiqwaIHt3VfPgE4BqlRIQtIhoQr6qidLnaRcEBqU6I
	gdbgizd3tHYkVCLAcUy9QmKLLeLKRw1wjUAI3qo6sR0BbOQ4UV3MHeBi9vNqmaxhvFQ==
X-Gm-Gg: AZFdTZcm1taZzplZ/NjJTPgpzHvZqpyDvo9TNpCca50TgZxVKKRtASEy7Un+Gy8LkDl
	Yq11nDPpWmXWDhSJwwJPERIOxhODLodDXXrYSvbocMmIgELWPh43ZL/OMx2+uimDNnttEGvrmv/
	KqaLifX765HWTuhcVQhKQ/MXv+Q4vWUwx8T2B5QdWGEhASpZ+YOPT0aCBd1fJq7xOsQ1kjEvN64
	fbZtvrLYwDvOBhPZcJIiExD211Z1+V0bJ328Yp/qMrSlMvBdswS5JQPvOE0Yy6F1qa7/v1R0Mek
	vfj3HQcXcYozaKoObk66bkP+zTHCvwSZVIodc1QCgyVuq0Bpq+cr7vLFNWVcoDPqmKcAW4pwk+i
	oFtLfcGX7czelA6shwUtJVB8p0ZAXTQrGRE6TD+L/UrSf9lrxFtZvxMELTgEhIsQJ0NgQiMHn5g
	M=
X-Received: by 2002:a05:6102:508f:b0:7db:30a6:d8ab with SMTP id
 ada2fe7eead31-7dbd03a74eamr825180137.35.1797408260316;
        Wed, 16 Dec 2026 00:04:20 -0800 (PST)
X-Received: by 2002:a05:6102:508f:b0:7db:30a6:d8ab with SMTP id
 ada2fe7eead31-7dbd03a74eamr825163137.35.1797408259799;
        Wed, 16 Dec 2026 00:04:19 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:19 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v6 24/25] arm64: dts: qcom: mahua-t14s: add WSA speaker
 protection VI feedback
Date: Wed, 16 Dec 2026 08:03:22 +0000
Message-ID: <20261216080323.19893-25-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX4eil9YB/Qt7F
 CJHmgyTBYH/zEOok3pcWSZO5gHg/qOeg6ljSYnnC6wfM5QOQd08Y2o413R00HdfnggVzulA+GdH
 VFok6Rfn9BmuGPOXv7nNs4qyg0A0h1g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX48fQusxuC9LL
 EkIHdNQCWat48EofZ06InhWWIXj/dBazIJwY1flEyiGkaJqXKIwjXyU4KTvZ095TJB1zcvEOrTD
 IqddKOAF/4EuFllxVTvBkV/Z5sy6ZQSzTndSYc/6U+Jf7+l8q0l9f+QrtCwkudufFlA/HRIs4si
 /EGe/6ZRym5nC6bimZOhl/Jmr6louIEChzJFXKoSnvzSt17xCZDcGl84jhVzO+e3ma5pTqAHfso
 49/z8iOCLycm0Ifru2PTCUalHxmjJKJeekEATUAGtJh+rrto/VJbxZaXOgSPHKJ/eP9Lrct8D+e
 Jb9U2vHLlBRuh22whaVOKghNxRaZv7tjGKThxv7gfsjhlwRW9dnrtHTif+ErD2+//+aCrYUrjFY
 fcCAizR4dJdJuiOUakmh5z0ckY3j7FtBvQ2vDDZW8/5GQ6fC9vR6h1H8pu5pwSpAM8jOBm3VzdA
 Jj+UCj/8RjCYzRlGgkQ==
X-Proofpoint-ORIG-GUID: fuSXYN5uj6TvmWZZRvos4uOKnBNddEhM
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b224605 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: fuSXYN5uj6TvmWZZRvos4uOKnBNddEhM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: NXWVY5SOFQFELWYUAMUP5VO3UNC7ISN4
X-Message-ID-Hash: NXWVY5SOFQFELWYUAMUP5VO3UNC7ISN4
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:58 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/NXWVY5SOFQFELWYUAMUP5VO3UNC7ISN4/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on the same WSA Playback link. One
MM1 playback open brings up both chains via the machine driver's
multi_direction_codecs flag; the SP<->SP_VI control link in the
topology handles the DSP-side pairing.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 26d6d8285e04..35419545d715 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -269,8 +269,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>,
-					    <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -928,7 +931,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -940,7 +943,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

