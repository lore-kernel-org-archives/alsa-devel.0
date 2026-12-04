Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1808606A322
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=G8Atug3e;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XcyOcroJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uko3lT6+
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BF6F7603EF;
	Fri,  4 Dec 2026 20:48:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BF6F7603EF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413701;
	bh=jHk9j35gDdj+QlzsVFw7ow8avcLpSZr9J6MCRlBDoNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=G8Atug3ef5UbdLyraBcJAxJBnZvu6/BuVAOU5dvSni3MeHmkOcnVE90+kd1r5LZfh
	 9+idOs2fWDCI/INr+IHC2x9Urr1ClFOaliLUj9gx5vUPExdIDu1TkfFQe/PNO7BVD7
	 8i3+cZqqEl1RGrNXK3uqpRj9VlM3iRq108lCCoNs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5F908F89781; Fri,  4 Dec 2026 20:42:55 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E242BF8977E;
	Fri,  4 Dec 2026 20:42:54 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EBB70F805AA; Fri,  4 Dec 2026 12:32:01 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383918;
	b=VRx/E1Fjs4WIEr00j5pDkQQ34SlJnpsvCWVetUIZAI2p4AAyAif32KVFizEgtyJ1ZOeL
	 pyAn70fkbDa6E8nYmgJ++DnSOWUX3knAb+QH8EkGcgn+WTo4d/bKQPfUy3YXk9cSOIVXZ
	 Pp+NTRcBMTt1EkpYMYzYv4oA/rAjkxSa5mzEPEK3ahwgPU75drX6xmr/g9zo8wjkFK1O7
	 9pisRXOVX3hg/X0JWWE+ulgvdyG4w3xxiMXF+I2Qv7Fxgahy0/APaQu/NPlzgbPxXQhQR
	 ffjhXxElSEHvPBGm/VRKHw2qD/ZCkGqX7HHa7LhdvGmCg5Df20zGmHkR3iP5bCXbpsQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383918;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=jHk9j35gDdj+QlzsVFw7ow8avcLpSZr9J6MCRlBDoNs=;
	b=SeP9Z0rZJriodRwB3H1KejAeqWvNK0l7N5x5SuFYKPoWLaXI9u2NgTNcnMvluMB5q4ZV
	 VPK5e5xRQyblKCyiG3zRyr7fj/zaObGkMLwJ/aarkd2cBVbOzFZ5ETRXcFsM/qoGUlFDD
	 ksLmFvdbjP3msWufxLgW+ZOg9Ujb4X1vNCYL8AwAH5kvhmbhCDJjKl9pzUS17aIw4DWy+
	 0CflG1EYLnDiUFNL+68dw3UoFB58e5c3MUBFdzRF5aXQp4u2E/yMFHk7NcPpHwf3ucINm
	 7C8ji9SZndD2WbWkbiL411IaPjUEHvCPaL4qrljfAYrGT/ofcLCbQQDmISzzmXJJ/XA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=XcyOcroJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Uko3lT6+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 13F68F805EC
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 13F68F805EC
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=XcyOcroJ;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Uko3lT6+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BI4fj3128827
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5Gf011Aith6
	DX+B1XglLqwWHfLVKijNPZXguC9oOkUg=; b=XcyOcroJVpPli6QtrO0HX782v21
	HWP1KF1c30A1F9AH1n6I8rF6pr8Mt6O4bDMg47YNL5lFXG2swxuvWWIRdlcAkYGp
	bCgmNy43LSk+Tv5A++gyXOGQNh6W2SCnB4mrd3EiUygIVI4WlK7AE17XDZHH1bjt
	GXVsYTuPKA0rJ3xIjiTjJkFm8wREyG6VdkWvoalTZpFa7U9xUj+0/zEs8xJl3qgt
	GfpD42kx/6k7NcYM36yTJYhkqmCJND4Xn/x6Ay71LSWaIJGE0nb/IYgUIMF2RJSr
	8dsnL/DPQsp0FDjpcH/KXFv+OeKi7eYTQsN9PG2V5bSNB1gCILUBxRwFDmg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uh37s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:54 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-98a9c848bf0so136894241.0
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383913; x=1796988713;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Gf011Aith6DX+B1XglLqwWHfLVKijNPZXguC9oOkUg=;
        b=Uko3lT6+x74ulbSJ1e8G5CgSiRwDYHVTuFzDguKUXeUIB4g/m7ka/GbTfDrOYqMBwm
         EmRr18xA7KTawKdyLjK3e+Vwwd9yWjqT1pGqsyVvsaeOi+gHiYf7DIJGZ14xjIuCaGpu
         +52wLhRDqqNorvVYC2weqfvHNAKI1ZGqrElhCVDclmKGjw4YP3GnXivtwaLtPUZGGH56
         NNp/mcDKc1YmsL4fXXQFKTvYs27pipVfgGkyoFJqYDduM4ClIsVGFUUUW6TdoFxxcvV/
         gOs1gtByK7abFQYmMftCQyT9QLzbIl8pycJraYOQFY/Umgf+0hJsZRoKnR3e3DlapGhf
         FE3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383913; x=1796988713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Gf011Aith6DX+B1XglLqwWHfLVKijNPZXguC9oOkUg=;
        b=xRAOsECpg+UrSVuguvAjDDkzv4MTpFffoLl36LsgBuUyA0LiVOA/X4/O82RuuKlLz9
         mqmTD2URnn3SoucWAzm3m4UFiEi9hCxp4/pqbuThaS0ZwVX7LtK0SjEFS5FAlmrBlxRn
         wWIwI4gBqXa7i06ShQw4ZEx3r2UO/cnTSZLxhaAnYJbAA40IQioUiZZHDhtJpMj3LN1A
         7O6BDrQwv7OrBGeU4uKKpRR3juhj2c/PqcqC4Nde7byMjHjyr4Xqgui6m79hh1HXZeFH
         4Bg1vIrKUnFIip9MNRzE+XIgNzUR6ZIQHWQatZWYRa/Zwex7kM4ypjxagUCy5LaIjFan
         xfKw==
X-Forwarded-Encrypted: i=1;
 AL+hErH7n7tLhECknLtHlzu2zNU43OYI6QUgq3uNWAExlcS0zb3DtdvoqesmREHQxCmZVDioNd24XSaf70cK@alsa-project.org
X-Gm-Message-State: APuU4Z8LhVXAiEa0RSVRF4tPQI5JLE7EFOLSjN3zkktZLkuGTSnVkK2i
	0didmLduJinyq7LQmgBBLrfwId6mLgzr75BREMJWeX3WptyUssuaDA15mXYnrCheHqbiQUYDU1N
	RvlnTqyuIPYyr5U1YgKIm6KpQB3fV/23DL0wdWOd1LlroOvOq89hnIP7qOA7wkXr1jg==
X-Gm-Gg: AZFdTZcPnX/oPThyh7SjJKKhbQMXblGDheW7TzW+iuQVGQGN994SlyFgjDlmPbLxoLB
	ipOaaFwvpjL5cr2R+mWBsADPZT/QOF4IubU+3s1+x2HlGhCj4jc3p04HL8VqhkTjiOXUwsTrJr+
	2BfxSHgB93ukggC5sSoGMeQnmRyZTG3AqrkH7FbWDqIJlh19I/W/Rvr/QWudPXEBlUqWQJPOKRr
	l8xEX50dbk22ivTM1lwuXEsf7IJEervQdUwlEIg+DfZbpY394QW5TfdInKEc0eb8oFkjvxTWVe7
	rRuDdz+SS8GeDZ2l8mG46OFzaO3PiQUT2FMDGzDgLUJHrINjiovpKQJ9sJGsvkJQl1bXnM4uSYJ
	9WT1xJtdWavKcenffkRTVdrtwRd3D28rhybkX8LxxL/5FqimlqQiZjy6UFqhlbjZO
X-Received: by 2002:a05:6102:5811:b0:7d2:8e49:f90e with SMTP id
 ada2fe7eead31-7daec85e844mr1116445137.27.1796383913027;
        Fri, 04 Dec 2026 03:31:53 -0800 (PST)
X-Received: by 2002:a05:6102:5811:b0:7d2:8e49:f90e with SMTP id
 ada2fe7eead31-7daec85e844mr1116408137.27.1796383912448;
        Fri, 04 Dec 2026 03:31:52 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:51 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 20/24] ASoC: qcom: x1e80100: carry WSA VI feedback on the
 WSA Playback BE link
Date: Fri,  4 Dec 2026 11:30:56 +0000
Message-ID: <20261204113101.1141644-21-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: WiIAPtrx2Lxj_wEM9vJMhgEusAoRkTTh
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12a4aa cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=XkUP1P5AsvUOVAuvPJUA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX4Zv369nfN7+m
 sD1WcwOfIulYnI15RSQkLDLjiDN3Q+grMEWA4lRjKNUzo5pWyJQXthvTeC0G1C/HtgjIGvxiM9z
 /sAbLvu3tlrs2SDKonoThk6clNnpgly/RaGY9Od6DsgMpnwgIFuhU643D4mm1F9zjnyh2ZWFxTx
 kQ5fHARrFPMw5EefA2SIVYA6feuAJgiP7S385/pkFgVheThuGE8PgPZlFX6nQTRUldEE7gFgcs2
 DaPSLp0uKyppRkuFl0dxxCdyfMlNHnrbFHe/bV/uB7F3Vx1JwpN1+qC/UOzACQ5zc+5Skr5yrgh
 SNZocSTS8Mr7LWOUveTWEvPz6OtkKLfjq8dWscVguLNxxBWSLSY+Mk5UYqMwDyr60N4vPG+oQ7r
 ak3BWhU1+mjNockJ2kwj4fLrEu6hwHyo4gQju7tnYsSCbo+plO/zgwR/RfNC/lG2ORAuaHo2cyC
 Mj/HaWk12qp9j83PkoA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX0JjPvrroXkI7
 4N6EbDZRVLYeEUKlQvZFJ0d92KpagkqlTI32rgMe4eT3Mh0wnwHZHV20CUKRonc1XKaMzim1kd2
 eaz9n0gxJZXNztTHWy3wmseIuUftLv8=
X-Proofpoint-GUID: WiIAPtrx2Lxj_wEM9vJMhgEusAoRkTTh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: F2UG27IAJ7RGROFYFIANM4IFXSZDYPMF
X-Message-ID-Hash: F2UG27IAJ7RGROFYFIANM4IFXSZDYPMF
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:29 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/F2UG27IAJ7RGROFYFIANM4IFXSZDYPMF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Speaker protection needs the WSA V/I sense capture running whenever the
speakers play.

Set multi_direction_codecs on the WSA Playback link so it can carry the
VI codec DAIs, with a params fixup for their 8 kHz, 32-bit format. The
core's capture stream events for such links power the VI widgets.
Nothing changes until the DT adds the VI DAIs to the link.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 4fe86ec062c4..745975574658 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -7,6 +7,7 @@
 #include <linux/soundwire/sdw.h>
 #include <linux/spinlock.h>
 #include <sound/pcm.h>
+#include <sound/pcm_params.h>
 #include <sound/jack.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
@@ -223,6 +224,28 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	data->jack_setup = false;
 }
 
+/* VI codec DAIs on the WSA playback link run at 8 kHz, 2 ch, S32_LE */
+static int x1e80100_wsa_vi_params_fixup(struct snd_soc_pcm_runtime *rtd,
+					struct snd_pcm_hw_params *params,
+					int stream)
+{
+	struct snd_interval *rate =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE);
+	struct snd_interval *channels =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS);
+	struct snd_mask *fmt =
+		hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
+
+	if (stream != SNDRV_PCM_STREAM_CAPTURE)
+		return 0;
+
+	rate->min = rate->max = 8000;
+	channels->min = channels->max = 2;
+	snd_mask_none(fmt);
+	snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S32_LE);
+	return 0;
+}
+
 static int x1e80100_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 				     struct snd_pcm_hw_params *params)
 {
@@ -374,6 +397,20 @@ static int x1e80100_late_probe(struct snd_soc_card *card)
 	return 0;
 }
 
+/* True if any codec DAI on this link has a capture stream (i.e. VI feedback). */
+static bool x1e80100_link_has_vi_codec(struct snd_soc_dai_link *link)
+{
+	int i;
+
+	for (i = 0; i < link->num_codecs; i++) {
+		const char *name = link->codecs[i].dai_name;
+
+		if (name && !strcmp(name, "VI"))
+			return true;
+	}
+	return false;
+}
+
 static void x1e80100_add_be_ops(struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link *link;
@@ -386,6 +423,19 @@ static void x1e80100_add_be_ops(struct snd_soc_card *card)
 			link->be_hw_params_fixup = x1e80100_be_hw_params_fixup;
 			link->ops = &x1e80100_be_ops;
 		}
+
+		/*
+		 * The WSA playback link also carries the VI codec DAIs when
+		 * the DT wires them in. Only advertise multi_direction_codecs
+		 * then, so stock setups without VI feedback do not pay the
+		 * extra TX startup/prepare path.
+		 */
+		if (link->id == WSA_CODEC_DMA_RX_0 &&
+		    x1e80100_link_has_vi_codec(link)) {
+			link->multi_direction_codecs = 1;
+			link->multi_direction_params_fixup =
+				x1e80100_wsa_vi_params_fixup;
+		}
 	}
 }
 
-- 
2.53.0

