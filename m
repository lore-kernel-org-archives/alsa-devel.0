Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA9C606A330
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=fBv9mwZ8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLDMsXgE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FXBZ1UbR
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 759786032F;
	Fri,  4 Dec 2026 20:46:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 759786032F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413580;
	bh=mKWahIm/eA9Gsgj2wRsIw+DdOAHs5DVnVrSgK1ocg5I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=fBv9mwZ8HDDXGabaZhIM0ihlrVmjZ4SGXJCpecNIqpUv2v6dRvLEmHtHbkIa3k+Kj
	 ivMv94AMsAnzo8ixAFDYO4iWIONuKz9ipmF803huFq38Fn0PxfwKsIH25Pbmv5rGYe
	 cxO/nd9gdF7QfD3aUG+zTAACeYbl9bdnWq8OMzDo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5AE49F806C0; Fri,  4 Dec 2026 20:42:18 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 6202CF806C7;
	Fri,  4 Dec 2026 20:42:17 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2FEA6F805B3; Fri,  4 Dec 2026 12:31:50 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383908;
	b=fuaj8tEmnKYZne4fAGEXKeJaAfNJC8p0uclKX3ZZ6d5qrpBQNxJN5rS+oBNBjW3/NuwD
	 qG1qt1nqMrjWTriNaZST1heIQC/ZmoCFm309sl26437mUHsyEiHH8ElZN7Vj+1C14jTTE
	 QFo40EIdE73GGKISprp9S2agFZCF7Hr9NK2PbS267yeyk5ZkGT1ziO05zHUaOw++umRMA
	 Vfva9GL5bU8SpRti5licrRIj5SljtMWopGf4JTF0WnR8pxg8GLHi3AQ63svI7GpoUIOr9
	 sQHQkuEvMlxTg6UJkXSmCcszPYiVINYdlvzERjxlwrcI6pKq9iHKluAjuSFiL1U2Aew==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383908;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=mKWahIm/eA9Gsgj2wRsIw+DdOAHs5DVnVrSgK1ocg5I=;
	b=SjoFVg4cahJJRgKdHbJJP4hNANnAoXs3F6QvelSJhywiyrUtN20vMuM5uZKBFj2f623t
	 PSdHJctA4c4MDgRHNY+znyOwIMDlEaN9EJnGt9bpGYjyYjXMaYc2fU3spTsvhJkcxlWto
	 RjXMwyX4O1ZEyjSQ25AN/en/F4c/U6JcII1Oi69raog1ZwulLgfkbNe4pjKKAWvneYxBw
	 v1Z1movNBGi+85yxxJ3YmaKDElkdNk9SR1n9G9ldrdfOGXQf4kisr0uRWlOLZjg5KMUFY
	 pF+7GV3oaubM4bt6kNwowV/iiXhMIeNCj67aoX0vCeBDIgN2+HIiUVwog5nxTZyBuEw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=HLDMsXgE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=FXBZ1UbR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id AB602F805A0
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz AB602F805A0
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=HLDMsXgE;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=FXBZ1UbR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIL9l839944
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gDoTw0U0beL
	wxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=; b=HLDMsXgEg7e1Hr9AzuGy5TsolKZ
	Kkl7xgL1inPSxpMov0R3pm49OU1Nz6Q+BLRUm0gIZ73s0ieZPvviQThrhCNoaw1K
	OIIUD3BwdlkHc8MoD2C38+S+6Q34biiRimC2E3f8rt9VgzdecnWOhBhoI6Z3AM8l
	F6bH53g3TuRVbKWnjUBdDeTYIC4Iy9O2F2B2Lqt93SYCdR42iCt3QgdDO1aZu6SI
	MvxhtJFVIqEbaglpHewcL1c09OBtdhB8Ahq8phHUoacNuu+1IqZOuDI0211/hXmx
	R+hUf/ODclWTZbYC9fL/otQGivnsk8plgz3/2KUH+szYOtgOg6/U471BnfA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ps4b8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:45 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921e4a71d6cso9746536d6.2
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383904; x=1796988704;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gDoTw0U0beLwxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=;
        b=FXBZ1UbRpvNoPvaodcFxTGu6T0q8xrKy7v+vZlIDCD4m8jv8KotoDCzXBGW5MiA9vr
         jRart5wMcJVPkgsfc5GtWABYa5UDiZok4A1ci7gVU+wKs1hIRgAsnv7vdaRKJM/LM8Em
         j3hCmAt9GcBBXyDjMFe4iPEsqCIQJGFGjUvS0KXUutgBu2eQ+hAeXntHgk8ZjVoJA00N
         Hz50MZu1YN6SbBcVNQhB7ZNONWSGRUv5To7s0A8HilYAuRyKJe1PqpYXsD2+LWx0Az1l
         zfbobbtXiGtIHgioVidl8SQTaSZkQAKH6/0SVIZ6Gl7p8Ir9w6Agty/0dYq1iXHW8s+x
         P3Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383904; x=1796988704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gDoTw0U0beLwxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=;
        b=HKyxY/5gCvKOM6H/1dCM0a71H38PnuEugyekzuZxcDndJNuj9+W4kx03ibRQACj3j/
         kTPaQddrb/dWyptQmYx+y3nCbl+cjICCkP7u2UGSPhFZx4z3e6UU/QQOnbxwOkeJuQi7
         1b8Zl7pWXROEz8B7NCtxAqRYYRK1fLBVDIGDOh7OtDnwRdC7PeepKCkwGz0UmedU7hgg
         oX9Ps+XbdE6MpPoQBFcrswHb4HKSF1zleXDPZv6LJID+7QRqFlqfr5DwWfZ8qSZQH2Eb
         Xnu+jGFZesaFSvvlvk/kaYyoPmokkK8nGqvW6DG7YfVzrIIjNQ+HEGq1igPul4CSNI+a
         O3uA==
X-Forwarded-Encrypted: i=1;
 AL+hErGwUCNMYJEA/3oK1zDb99EymSREBws7McBCAgiT14FJPEzNbPyL2nJL+bOkntLuUE9LcOg/zgCCDKA3@alsa-project.org
X-Gm-Message-State: APuU4Z+mXBWu7ItpYThCrAmiCUuyC5sWdA+O92pDfIxyXJ+7DmSxdaXn
	2IpqRp2bj/3FNU8C7nRH7tlkg3WgT/2SRJ7eS066QuZaelT/V20eCNPK2R3Mi6PKrSxoKisnaFs
	8/yGdtjPHnpc11xh5CRBANJCEIKX9jTKcr6/37VpO0DN+laXL/lw+8kJ1VEcO1JKSYw==
X-Gm-Gg: AZFdTZebFEOoJudKGyxy6Qa+xVMdfNI88CJdHU589WTEgZwvpNd85VgbO0dhAglNYiG
	+nnuRrrDU8OwSO8eb6uLekUDWRADC75bB5Bv5CvLrgzxYv3Pr39RvlRuwbPF+uBJg2SO9Fswp1c
	ZBHoLujBO0LEtU5rwToUQxM+jBnGjT35ElBzeNEvQOjuzS+luztvj6nLiFAt8e77LfU7yG05PpL
	rgsCrc0hiLsoDvaBJvG5aWEy2L3YhXRGbLSaQGI9w3uEKIfactoizgVuHTv2CHRJ+ow+44iC6eJ
	zZB6mk6t7HgXe1s/mTo8BZPXUNO1kNvIuD4zaqJ1PQhVg92/HpfmMLNuvxBWk5K/A6t6HCYOb+p
	1Acbk1GZ0vovv45XLqM5yhK79IH0H54kHwfgplcwpxb7tOWzJByziDO0MWiLJBlPQ
X-Received: by 2002:a05:620a:459e:b0:949:70ec:7e9d with SMTP id
 af79cd13be357-94a827ee0ecmr246017885a.14.1796383904423;
        Fri, 04 Dec 2026 03:31:44 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:949:70ec:7e9d with SMTP id
 af79cd13be357-94a827ee0ecmr246012285a.14.1796383903693;
        Fri, 04 Dec 2026 03:31:43 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:42 -0800 (PST)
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
Subject: [PATCH v5 14/24] ASoC: qcom: audioreach: send cached R0/T0 to the VI
 module in normal mode
Date: Fri,  4 Dec 2026 11:30:50 +0000
Message-ID: <20261204113101.1141644-15-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX8bSPOSmEICtF
 FZUsknnyc+8epD344FqbMt9wIKurnGDHWnpiixxSdtOpCFtRgpjpTSm7omEV2UKwjK52tRo3frv
 VPkqrXaMuIMR1E+nTQUrR9w2p9xani3K8dvq5SBXAWW6BdV77gaFKKMjP+TbPCVY5hwDS2ZPX1v
 XovNljRNip3mWKzlmkUI/eYFUlxcxuuaXzGWkUWxBpMK3+EBYTmBi5q1F+aDDV4Scv6fNFA/n3O
 3FxGC1dTUDNBuNIAgBM/FXwdgcd8B4R9Ywm3tq8mVY0JK+hmdos+EtM584zTSvnVjJAfkZ1hdDe
 brbPBI2XeYQ3iyMk2QN2hRgmKYqJLsuJaZlAIggWx0DfVtstzoVasb5pUz/l8QkYtM1JeCNnBtj
 jMzePAf8psKj0DzRl6dEfl/fVnjsShJeo1zAlTAxtyIpxxqqznshdToqnve3CfATgOD/QcpHhd7
 MjDRCJn5/fAjLn93NTg==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12a4a1 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Mwi3BovQvHUnjdVep3oA:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+vTrauxrhlqZ
 QHhmCuHOGH7RQkNq3xhfCCATL0ew6dwIdFbFGijxXKyksOeuTMmvlAkkswEDxMlfrBLPw8bMxCw
 ESmg6CwADfnCGZTAXgaF1zlDGfeTTHw=
X-Proofpoint-ORIG-GUID: 9K6YLJJqMH4XeeAeWuaP3hvXVHv57ZmZ
X-Proofpoint-GUID: 9K6YLJJqMH4XeeAeWuaP3hvXVHv57ZmZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: QEZ7WGX5JTMUNHF5QZ27TOG7GWRA7AVK
X-Message-ID-Hash: QEZ7WGX5JTMUNHF5QZ27TOG7GWRA7AVK
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:20 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/QEZ7WGX5JTMUNHF5QZ27TOG7GWRA7AVK/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

In normal mode the VI module needs each speaker's calibrated resistance
and temperature, otherwise thermal protection has no reference.

Send the stored values with PARAM_ID_SP_TH_VI_R0T0_CFG in normal mode
and store the result of each successful calibration. Values written
from userspace are range checked, and a graph whose speaker count does
not match the stored set is refused instead of being partly configured.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 211 ++++++++++++++++++++++++++----
 sound/soc/qcom/qdsp6/audioreach.h |  21 +++
 sound/soc/qcom/qdsp6/q6apm.c      |   2 -
 3 files changed, 206 insertions(+), 28 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index be37681f467f..3555c97c2000 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -35,6 +35,15 @@ struct sp_vi_r0_result {
 static struct sp_vi_r0_result sp_vi_r0;
 static DEFINE_MUTEX(sp_vi_r0_lock);
 
+struct sp_vi_r0t0_cfg {
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	s16 t0_cali_q6[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0t0_cfg sp_vi_r0t0_cfg;
+static DEFINE_MUTEX(sp_vi_r0t0_cfg_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -285,6 +294,15 @@ struct apm_module_sp_vi_channel_map_cfg {
 				sizeof(struct apm_module_sp_vi_channel_map_cfg) + \
 				(ch) * sizeof(uint32_t), 8)
 
+struct apm_module_sp_th_vi_r0t0_cfg {
+	struct apm_module_param_data param_data;
+	struct param_id_sp_th_vi_r0t0_cfg cfg;
+} __packed;
+
+#define APM_SP_TH_VI_R0T0_CFG_PSIZE(ch) ALIGN( \
+				sizeof(struct apm_module_sp_th_vi_r0t0_cfg) + \
+				(ch) * sizeof(struct vi_r0t0_cfg), 8)
+
 static void *__audioreach_alloc_pkt(int payload_size, uint32_t opcode, uint32_t token,
 				    uint32_t src_port, uint32_t dest_port, bool has_cmd_hdr)
 {
@@ -1475,37 +1493,20 @@ u32 audioreach_get_sp_operation_mode(void)
 static void audioreach_sp_cal_watchdog_fn(struct work_struct *work);
 static DECLARE_DELAYED_WORK(sp_cal_watchdog, audioreach_sp_cal_watchdog_fn);
 
-static void audioreach_sp_disarm_vi(void)
-{
-	guard(mutex)(&sp_vi_r0_lock);
-	sp_vi_r0.armed = false;
-}
-
 static void audioreach_sp_cal_watchdog_fn(struct work_struct *work)
 {
 	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_CALIBRATION,
-		    PARAM_ID_SP_VI_OP_MODE_NORMAL) !=
+		    PARAM_ID_SP_VI_OP_MODE_NORMAL) ==
 	    PARAM_ID_SP_VI_OP_MODE_CALIBRATION)
-		return;
-
-	audioreach_sp_disarm_vi();
-	pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
+		pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
 }
 
-/* Finish before writing the mode so a trigger racing in cannot be clobbered */
 static void audioreach_sp_finish_calibration(void)
 {
-	cancel_delayed_work_sync(&sp_cal_watchdog);
 	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
+	cancel_delayed_work(&sp_cal_watchdog);
 }
 
-/* Release the delayed work from the module on unload so the timer cannot fire */
-void audioreach_sp_shutdown(void)
-{
-	cancel_delayed_work_sync(&sp_cal_watchdog);
-}
-EXPORT_SYMBOL_GPL(audioreach_sp_shutdown);
-
 int audioreach_trigger_sp_calibration(void)
 {
 	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL,
@@ -1559,6 +1560,86 @@ static int sp_vi_q24_to_int_frac(s32 val, int *frac)
 	return val >> 24;
 }
 
+#define SP_VI_R0_MIN_Q24	(1 << 22)		/* 0.25 ohm */
+#define SP_VI_R0_MAX_Q24	(64 << 24)		/* 64 ohms */
+
+#define SP_VI_T0_MIN_Q6		(-30 * 64)
+#define SP_VI_T0_MAX_Q6		(80 * 64)
+
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	memset(vals, 0, count * sizeof(*vals));
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+	for (i = 0; i < sp_vi_r0t0_cfg.num_ch && 2 * i + 1 < count; i++) {
+		vals[2 * i] = sp_vi_r0t0_cfg.r0_cali_q24[i];
+		vals[2 * i + 1] = sp_vi_r0t0_cfg.t0_cali_q6[i];
+	}
+}
+
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
+{
+	struct sp_vi_r0t0_cfg new = {};
+	unsigned int i, num_ch;
+
+	/* One R0 and one T0 per channel, so an odd count cannot be complete. */
+	if (!count || count % 2)
+		return -EINVAL;
+
+	num_ch = min(count / 2, (unsigned int)MAX_SP_VI_SPEAKERS);
+
+	/* A trailing all-zero pair is padding, as zero is not a plausible R0 */
+	while (num_ch && !vals[2 * (num_ch - 1)] && !vals[2 * (num_ch - 1) + 1])
+		num_ch--;
+
+	if (!num_ch) {
+		dev_err(dev, "SP R0T0 has no channels set\n");
+		return -EINVAL;
+	}
+
+	for (i = 0; i < num_ch; i++) {
+		long r0 = vals[2 * i];
+		long t0 = vals[2 * i + 1];
+		int r0_int, r0_frac;
+
+		if (r0 < SP_VI_R0_MIN_Q24 || r0 > SP_VI_R0_MAX_Q24) {
+			r0_int = sp_vi_q24_to_int_frac(r0, &r0_frac);
+			dev_err(dev, "Channel %u R0 %d.%03d ohms (Q24 %ld) out of range\n",
+				i, r0_int, r0_frac, r0);
+			return -ERANGE;
+		}
+
+		if (t0 < SP_VI_T0_MIN_Q6 || t0 > SP_VI_T0_MAX_Q6) {
+			dev_err(dev, "Channel %u T0 %ld.%03ld degC (Q6 %ld) out of range\n",
+				i, t0 / 64, abs((t0 % 64) * 1000 / 64), t0);
+			return -ERANGE;
+		}
+
+		new.r0_cali_q24[i] = r0;
+		new.t0_cali_q6[i] = t0;
+	}
+	new.num_ch = num_ch;
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+
+	sp_vi_r0t0_cfg = new;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		r0_int = sp_vi_q24_to_int_frac(new.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "SP channel %u: R0 %d.%03d ohms (Q24 %d), T0 %d.%03d degC (Q6 %d)\n",
+			 i, r0_int, r0_frac, new.r0_cali_q24[i],
+			 new.t0_cali_q6[i] / 64,
+			 abs((new.t0_cali_q6[i] % 64) * 1000 / 64),
+			 new.t0_cali_q6[i]);
+	}
+
+	return num_ch;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
@@ -1623,6 +1704,14 @@ void audioreach_vi_calibration_event(struct device *dev,
 			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 	}
 
+	/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+	if (success) {
+		guard(mutex)(&sp_vi_r0t0_cfg_lock);
+		sp_vi_r0t0_cfg.num_ch = num_ch;
+		for (i = 0; i < num_ch; i++)
+			sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+	}
+
 	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 
 	/* Edge-triggered: the mode auto-returns to Normal on terminal state. */
@@ -1675,9 +1764,9 @@ static void audioreach_arm_vi_calibration(void)
 
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
-					    const struct audioreach_module_config *mcfg,
-					    u32 mode)
+					    const struct audioreach_module_config *mcfg)
 {
+	u32 mode = READ_ONCE(sp_operation_mode);
 	u32 num_channels = mcfg->num_channels;
 	struct apm_module_sp_vi_op_mode_cfg *op_cfg;
 	struct apm_module_sp_vi_channel_map_cfg *cm_cfg;
@@ -1705,8 +1794,11 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		audioreach_arm_vi_calibration();
 
 		rc = audioreach_register_events(graph, module);
-		if (rc)
+		if (rc) {
+			audioreach_sp_finish_calibration();
+			audioreach_sp_disarm_vi();
 			return rc;
+		}
 	}
 
 	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_speakers);
@@ -1767,6 +1859,73 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	kfree(pkt);
 
+	if (rc)
+		return rc;
+
+	if (mode == PARAM_ID_SP_VI_OP_MODE_NORMAL) {
+		struct apm_module_sp_th_vi_r0t0_cfg *r0t0_cfg;
+		struct sp_vi_r0t0_cfg snap;
+		int r0t0_sz;
+
+		/* Snapshot the cache so q6apm_send_cmd_sync runs with no locks held */
+		scoped_guard(mutex, &sp_vi_r0t0_cfg_lock)
+			snap = sp_vi_r0t0_cfg;
+
+		if (!snap.num_ch)
+			return 0;
+
+		if (snap.num_ch != num_speakers) {
+			dev_err(graph->dev,
+				"SP R0T0 is for %u speakers, graph has %u\n",
+				snap.num_ch, num_speakers);
+			return -EINVAL;
+		}
+
+		r0t0_sz = APM_SP_TH_VI_R0T0_CFG_PSIZE(snap.num_ch);
+		pkt = audioreach_alloc_apm_cmd_pkt(r0t0_sz, APM_CMD_SET_CFG, 0);
+		if (IS_ERR(pkt))
+			return PTR_ERR(pkt);
+
+		p = (void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE;
+
+		r0t0_cfg = p;
+		param_data = &r0t0_cfg->param_data;
+		param_data->module_instance_id = module->instance_id;
+		param_data->error_code = 0;
+		param_data->param_id = PARAM_ID_SP_TH_VI_R0T0_CFG;
+		param_data->param_size = r0t0_sz - APM_MODULE_PARAM_DATA_SIZE;
+
+		r0t0_cfg->cfg.num_ch = snap.num_ch;
+		for (i = 0; i < snap.num_ch; i++) {
+			r0t0_cfg->cfg.r0t0_cfg[i].r0_cali_q24 = snap.r0_cali_q24[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].t0_cali_q6 = snap.t0_cali_q6[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].reserved = 0;
+		}
+
+		rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+
+		kfree(pkt);
+
+		if (rc) {
+			dev_err(graph->dev, "SP activation failed: %d\n", rc);
+			return rc;
+		}
+
+		/* Protection is now active on the DSP */
+		dev_info(graph->dev, "SP active in Normal mode (%u channels)\n",
+			 snap.num_ch);
+		for (i = 0; i < snap.num_ch; i++) {
+			int r0_int, r0_frac;
+
+			r0_int = sp_vi_q24_to_int_frac(snap.r0_cali_q24[i], &r0_frac);
+			dev_info(graph->dev,
+				 "  SP ch%u: R0 %d.%03d ohms, T0 %d.%03d degC\n",
+				 i, r0_int, r0_frac,
+				 snap.t0_cali_q6[i] / 64,
+				 abs((snap.t0_cali_q6[i] % 64) * 1000 / 64));
+		}
+	}
+
 	return rc;
 }
 
@@ -1822,14 +1981,14 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		rc = audioreach_gapless_set_media_format(graph, module, cfg);
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
-		rc = audioreach_speaker_protection(graph, module,
-						   READ_ONCE(sp_operation_mode));
+		rc = audioreach_speaker_protection(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION_VI:
-		rc = audioreach_speaker_protection_vi(graph, module, cfg);
+		rc = audioreach_speaker_protection_vi(graph, module, cfg,
+						      READ_ONCE(sp_operation_mode));
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 9f1ef0a3e510..780d3df717d0 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -723,6 +723,25 @@ struct param_id_sp_vi_channel_map_cfg {
 	uint32_t channel_mapping[];
 } __packed;
 
+#define PARAM_ID_SP_TH_VI_R0T0_CFG		0x080011f5
+
+/**
+ * struct vi_r0t0_cfg - Per-speaker calibrated R0/T0
+ * @r0_cali_q24: Calibrated DC resistance in ohms, Q24.
+ * @t0_cali_q6: Calibrated temperature in degrees C, Q6.
+ * @reserved: Padding, must be zero.
+ */
+struct vi_r0t0_cfg {
+	int32_t r0_cali_q24;
+	int16_t t0_cali_q6;
+	int16_t reserved;
+} __packed;
+
+struct param_id_sp_th_vi_r0t0_cfg {
+	uint32_t num_ch;
+	struct vi_r0t0_cfg r0t0_cfg[];
+} __packed;
+
 /* VI per-speaker calibration event, raised every frame in calibration mode */
 #define EVENT_ID_VI_PER_SPKR_CALIBRATION	0x08001511
 
@@ -1115,6 +1134,8 @@ int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      uint32_t param_id, uint32_t param_val);
 u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 6494eb80f089..c410e2f6e6a3 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -950,8 +950,6 @@ static int apm_probe(gpr_device_t *gdev)
 
 static void apm_remove(gpr_device_t *gdev)
 {
-	/* Release the SP calibration watchdog before the module goes away */
-	audioreach_sp_shutdown();
 	g_apm = NULL;
 	of_platform_depopulate(&gdev->dev);
 	snd_soc_unregister_component(&gdev->dev);
-- 
2.53.0

