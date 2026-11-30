Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B4E606A33C
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ZDnjp27r;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IL9KtU/e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iAI6GVR+
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D568160445;
	Wed,  2 Dec 2026 11:49:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D568160445
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208586;
	bh=5SJLTe9UkZDXXEFvN4C4QtdPXnglTHm4W48DAhJoCcU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ZDnjp27rKFMWTeobdPnwddLwJEGejXIit2gI2ljmh5l6I5kYXLY6R/sJ+oxQAIx5M
	 1GN/i44hrVsUK0IOB0bu3iSRwf0c3eC//vWOh8Ia59hD2JHFoQaTqk7OtI82gnBfTz
	 CzM0O1idTbf1icZWaXoCZ9P6pxsmL+7QZUmu41Vo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id ADFB7F89A98; Wed,  2 Dec 2026 11:37:48 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A61C4F89A7C;
	Wed,  2 Dec 2026 11:37:47 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F0A7FF80542; Mon, 30 Nov 2026 22:23:53 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073833;
	b=T1NOToXYoKWCnwp4x+Xtbg7KOosY48Mli8vDonHffnkH+C6NfJFMf2CVxbKhcwIJpD8e
	 xLptxECIs0ryRvrKM0Yf1pfjWxRt2XedbQEiE/M1UaCssYDKGGSPs/7TItLOJ0YXf0nAM
	 P+bQL6nTxVJIvP1Qc7ioobG4VhU0+XLzi3vFoP8UzbTIsjuSBlC/UIrCgjuTsKFE4vOFf
	 V1+ssC36mzVlBPYbNxlFo66H9ZN7PSuqxDorTHsPWj8L5WmhRgTEDJTxwOkB0m2oO+dCZ
	 FewHH23QSLXnggngouwU1ZE8MfQhgMazzn5ZxULB2ZhsmwXadzaKEaWgsDfFh97gNXw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073833;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=5SJLTe9UkZDXXEFvN4C4QtdPXnglTHm4W48DAhJoCcU=;
	b=Rauzu2Y+fjj2Vw9nFOwr13EL97Jz1VESWF+uS8wYgmUSMB+0gNa++CCbZg7tuwUgG/OU
	 8MXdYoxm4N+EAoUiBKonavjETIS+HIg4BO0cyVZOk1olXZoEqxizFI9ZPaBmAGcXsVenU
	 gXmnTx36edQ/RiHqOG+FTvHKs5YmoNAbdpeZ9dceUYBnE6ZvVcwkMMEjppjdUV82DTGVo
	 ZOdraP4W13ceiyMcYwVI9zrNP3wE/rHzVz5SpwrQKF4GepOkqGYDCj12jRcgMbOHtlN+S
	 8PWWNYVOOciNsvJMlB4259xcm/9WME7qRsOoAdjmGbfP/At4VnytELTwh8U7nPCk8Mg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="IL9KtU/e";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=iAI6GVR+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id C4E95F800D2
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C4E95F800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=IL9KtU/e;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=iAI6GVR+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQM8Y3838687
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=BPVuQqCEwTK
	kNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=; b=IL9KtU/eAJsDlYLND2xaTFKswxE
	rZx0iZZkMeL6icJ8ppWIvaE8Bpqyzl33eX7OnXKp6JQ2ITOBfRkmilX4Vo7TN5PG
	+IxL6zj2gddWaOrK+ZKHGv5wbwRQcHs8dYwpvM5W3Cl0/lr3NfLN4xK74HrQhqag
	A9SX9olehQvY36qpjP292Lm9uh3vitP3NyxWPFJfUJzIwn2PRQqugI+krXcuguti
	subTToBVb/PtPmg7Cq9cBgmomVQhhjTp7kjrs1bTyHEzoZtudryaADQSsQ5rXVCy
	ydSEvS0GrGLELl0fvjR9WUoCyi5QuSG1Ocr6o/IBdBGMVUweuKHl6zOhwUg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0tvqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:50 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94960131b4eso1027307985a.3
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073830; x=1796678630;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
        b=iAI6GVR+IfT6hfKTmrNluRamcdFovxUXJDVppSV3K2e9aCSFlQL94PhhSltslyPv1+
         6IHoF0a9lbv7kTvAFEykG7zoo/BbgB4Yqj2PVLphPA6bFK0wQ3Pgu34OTp3rxdKUTydw
         pIEp6Gv2/cLcnQnxONTZ2ZF5GILgkkzlKUZqDgo8XXJVoeQeVq2HBH5a0se10pagHf10
         rVNZM01WX7kXKmyeJZeRWuNJ2GmEFaQvCnf9KNx//H4h59KAtu1UEZ7da7pZSWKJxs9g
         45MB0Pejuyl8hdxeTDatC8e6Jp8N98tPckoB/W+73GmId8BVgCbnM7QtvhpQ4eS9CeE9
         OCoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073830; x=1796678630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
        b=TvIjbONSMnBhVEvvVUWQMKXUOndomLfCGnIoNgPM8VKN9pUV+xbgJJueWDk6t9tA/m
         kJE5U3/k0aBtwPFzELMTyAZh4eXyVSLHNxJWonOxUw2Zdg8x82CkHPpXO0WSIWLlngb/
         5F4rYHFywrowv8hQt09I55Vzv75gCgtLJHsn/7Kw0x2E9NjEbkwNWoLl0ogd/zwfMVN4
         gQw3BtXMMjjS3+jZ0AmO3jzQg+8O8FevTiVEzGwSMegTtHonRBfUxFUf+PNg609ZClwU
         70z97jrnFrPzmMcTn5HGIS8Ag1y7XzJhaIEqrj7ByenXPOJJT6e4bpnnkgpwthtt4BQg
         hw2A==
X-Forwarded-Encrypted: i=1;
 AL+hErGL2gWLOT7vG4KurcSqEVEWbpwX/AweCEBCKesWoanoKJBvQD6KD3rkUQ7qe/xkw/OG4nmAu53L3KrU@alsa-project.org
X-Gm-Message-State: APuU4Z84UmXSleDbO8prmEPxK1qcMYN99aBNh5qTLhFXsGLPIgx940fE
	Rj7wMc2R/yFd9B+C+tvQdQk5D75O55ahQL2n6dlr4kS1oAR4tmQDfaruVFywroDfk63Q3WUOO3O
	y3Xu/NU7wIP6QTYfXqEl2LL1NkYJ5awwyNNpFA2+dLE9cL1A6ggdLs11Z7gHti3ddYg==
X-Gm-Gg: AZFdTZc3IdYwqv1grMTHo4JBx4lgwbTJarmxTRp2ohXNBXNmIsJbk+BaVxI6A2TxVU3
	agQJBbDT2qv930HBfELCg4fSQwLL1twqB660E6gPbdal//PZE/1GaD05IEUmDWVJ0yBVbnGtLRY
	dawdXqyAndh9eKKcUBg9DqFtkWZoPKPy6UcHgRXZDXYEYgjwNOrc4yeT5BjxWc+gsldkTDK4ESR
	C/Xv8dn1SL+NOmRVb4PBnyo5qt81tAO3hmLK1NHtI7jRsV7bRGN3jhtOTx3UCf3v3eB4SIAmS7D
	3mJD8d4SQFBrK20wbwEmBG5e3vqFm7Q3XK7QuG6Qjhw0y42uwBrqImUjv8dtjyBQRdlaQgbrXhG
	gUcAp2rJ9oupHQNuFCTQZgJpIpLzerKFlGndSXBNPQXaTfrlKmdoxtC32g29A0uW8
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id
 af79cd13be357-949ba9b7e59mr5972243785a.24.1796073829605;
        Mon, 30 Nov 2026 13:23:49 -0800 (PST)
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id
 af79cd13be357-949ba9b7e59mr5972238985a.24.1796073829137;
        Mon, 30 Nov 2026 13:23:49 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:48 -0800 (PST)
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
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v3 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
Date: Mon, 30 Nov 2026 21:22:56 +0000
Message-ID: <20261130212258.7376-23-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Ghq5zlE6E0ql37P_y9ukXG37jDczRX-c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXyRqMs9ozzqj1
 0ZiwWr5uVJONta9SpUwG3EMlFe9QuGgWBuvlTorRq+QF/qQiMF4qFEkROkG0Ybr9fTTOl3oFNbc
 tEGpN/oeePmoG8mytN2bJahISSVP76I=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0de966 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX+d2yHhC9eo2F
 RZABWHXcbadE8+Q/CMDnAb9CF/uV8yk+zBPY7hLi6aL0py9Wy+ogDSZpS3u9N/oELqhAbt6rrDE
 bodGLRr4cVw1wCaHSgo0Mhw912vBkVqvn0U8IpCUrth3nSQyhTlN4mdOvs46Wim/mdxaJaeT6m1
 WACtykTFHtexv4bqxTaeIeTVwN9Fr2iCfXFoW/dTQDqSiNtT/wiWsxSNMeXLJ3cZHuphac4KyL0
 uPxFWOZGuDGFLpdh3CXFwMCEneqSpYvK8FwgZ2cTjgF04/PY/RCH3rziv1MjsVLY5keL3SStvbu
 DZaIkiE1YWg6wIOrJikRaD5sp26X23JIbYcp9UfFvcrqdEXcelx8eH40yqudx2MACl/UW1IcTP7
 trGEl4I2LIkxMsZ4Zsnk88wCHRjNG3aEbyVbjk/GgxWjXiSECDrUpuF7ifuzVZJ0xOAjkAX/+wl
 6XIf2RMANVxXKfGdo7w==
X-Proofpoint-ORIG-GUID: Ghq5zlE6E0ql37P_y9ukXG37jDczRX-c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: MNKJM75OU7QU62AETE66QWLEXLT763UL
X-Message-ID-Hash: MNKJM75OU7QU62AETE66QWLEXLT763UL
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:34:56 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/MNKJM75OU7QU62AETE66QWLEXLT763UL/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAIs to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
buses on the same WSA Playback link. One MM1 playback open brings up
both chains via the machine driver's multi_direction_codecs flag; the
SP<->SP_VI control link in the topology handles the DSP-side pairing.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index cdc24b273877..8da2d51127c8 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -255,10 +255,16 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_woofer>, <&left_tweeter>,
+				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
 					    <&swr0 0>, <&lpass_wsamacro 0>,
-					    <&right_woofer>, <&right_tweeter>,
-					    <&swr3 0>, <&lpass_wsa2macro 0>;
+					    <&left_woofer 1>, <&left_tweeter 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>,
+					    <&right_woofer 0>, <&right_tweeter 0>,
+					    <&swr3 0>, <&lpass_wsa2macro 0>,
+					    <&right_woofer 1>, <&right_tweeter 1>,
+					    <&swr3 12>, <&swr3 13>,
+					    <&lpass_wsa2macro 2>;
 			};
 
 			platform {
@@ -810,7 +816,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -822,7 +828,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -838,7 +844,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -850,7 +856,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
-- 
2.53.0

