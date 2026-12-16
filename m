Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EA8606A322
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=fNmDJzu5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CY9VdVoU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=agI41xpn
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 0920E6026B;
	Wed, 16 Dec 2026 18:11:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 0920E6026B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797441120;
	bh=OltnhFVLTuypYsGGl+2N8WLqUWy3rGb9KwPYHBwB66M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=fNmDJzu5hBu2DjpMaM/1MO+1WMOPgRs6wZPiKoC01mjIB011CC7ZFeFkA9UqUgmFo
	 JK36Hrg3bTAPq05gArcaY+w3CPbIQpl7KcT7DdnYJ6dCRBYzYCbPHh80118bFR1ZPw
	 yydzE7nrCd4/YAAtd54YDDOLJed20mGQ/AQpp/Rs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 14E9CF80C7E; Wed, 16 Dec 2026 18:04:25 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 37604F8990C;
	Wed, 16 Dec 2026 18:04:24 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5021EF8069E; Wed, 16 Dec 2026 09:04:22 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408261;
	b=Gag5UtxEUFcojpMFzdb0zsz6DTrbchiYYvT2TSAoupFdvsZk7PxIXAslDLy0NLvPygDb
	 ehOC9EokVTVHQzWSiS6Sz88Ohq65VrFcqYRC57P3KDUJpx+JIqsyQtUmMFVfyE5dFBpB3
	 T0aIJoloFpQOToThc5cZbZh57dJzlGbQF2je2ljyEpBrMT2NjhgrQxWxpH4dn9zQ19URI
	 A2nqT9fD7x57UQshsQ/EWSYEwX9JEls/gdQUFLfkfrL1JHW7yjje3tR8GAPRQjfmMxXz/
	 6s9nkJ2qwyY2wL3zs86x4cvx6B/Q6P4M0DBK9/hqNXzlAXC3STMdkVkOru4GSoOKFMg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408261;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=OltnhFVLTuypYsGGl+2N8WLqUWy3rGb9KwPYHBwB66M=;
	b=gyZDUfP3c1i+i6KyJ8o6wH1lW5rh2c4XRQ7w24Lt4oco1rPOEbx/Ywc9zS4CGzdltxou
	 fSEz6flU8EHsBAggD9GYag03lZETYFboj/zb+M8TpTvcl232KW1P1GPGe+izz+6ZxXlzP
	 +ikQIGXHuUeTA9hWjEJEwayH8SZF6hmGX8W+HdszED3UMoRkGfpuHu9zSmjn3HnNlYZe5
	 xldDaL0yy//wdbgLLWAh1ju9Q1HoIzd312ipCutjyAhfjEMnvQ3ExDUX/p0ZUwTDdO8je
	 Be/TNoGSjOvd0c9knDKkkNoi1ke8wIu2YWHcDmdUPCslEOgvuUm/HG/oLX2lD/dOcfg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=CY9VdVoU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=agI41xpn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4D196F8012B
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4D196F8012B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=CY9VdVoU;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=agI41xpn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7slTM977897
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=H4Et3zRFe8t
	0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=; b=CY9VdVoUnWS8hDz/CKrfMbRUI9e
	SXhKhpw0x4gvDpPJXgL71V3mkq+D3wQzf7BTouGamALWdlUFhWxTuFZyVZoGkDhz
	bGgXzNnK5VEu/1h3Zgk2Hm4L82E87pCNu34BvQMSaJdQxKrQg+XGgA5ktlf3Lw/7
	1aBXOKIOTqv12xbGJfEpKUuCxLfk8OHneenEMO5OW7ZGKf4ugsGks02HbcgyUMcH
	WdcK3GEI9HLr6YShCK1I8eWzjVnisSfEBy83Z0ELTiXR5LZcC+/tqFmQWlnW/2sH
	HYP+UK5SvrcjRmc2PZCUC4kbhFXqHh95dENqT7rEb9ifwTzOnJR1Ch/1XJw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn52hru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:18 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7cc37ee6562so314394137.1
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408257; x=1798013057;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4Et3zRFe8t0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=;
        b=agI41xpnOaU8lerb48K4x+BgPa3O1AZBEWcCB3jogb5Hx4i5ivuvX9lxZOeaI268qf
         L4hjcKv7edJvPHJgnleIFJyvgq3Npox1sviiHZ/r+zgCozrpGjS4It1EtYy4fZHmVePS
         yWeKg0A15PRJqHFXqoVzlfoU1Cgeb/gk9sv14/Dadu9SGIE8mjndtzyYGTbNDEGordrW
         JxCg+H+Dv79lWyskrFHl0W/hXCYE4z+W0V0q6+YTrkobYPxaBHdtHciSdoxeA2ZEp8s8
         dZDoYkVhQ1PjiilHMmahodOQfyiL7Be2+gU3Ucg42R8rW9zEaTrBlw3hZ05vrhb6HGlz
         cpIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408257; x=1798013057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4Et3zRFe8t0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=;
        b=EzlQ6x37UjRy39Vjz29Eemd2qPTdkzCMltpTwbeleC0NDLwvVcO9eXWtkHmvUDJNp8
         uwdL/sjKNbVSXh14ufkSZHzVVZkmkpLdDmlm6WkRqzQUCAo1CSXlSTN+2I7RdBdmvrJG
         S2jiQnaWfcwl5RH/sfZFu200riHoJLFdDQVlm6G01kKbO+clXVPDFp6kET7284Yet/us
         5bRoMpvSdLdeSMgznQ2e4uKY7ENNkDwzrfDu1wjiZL9HYn/xkLd0xBaESwh1mW2EUF9D
         jgB4dSiTiCRunO9FZIczvCSnSzPiQAgwjnVGTvmz4aM4ZY52Lv5FHcq2czqppjJkoBdI
         dvRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGas22YzjMzKCXAjOZ6Et/kqnxP791a/MeK65i4o1JKL7z4PF5WFk5j/c50pEaaDUPi1HFPNWEISPJO@alsa-project.org
X-Gm-Message-State: AB4q+uE2NFD9ZE4JCU/v8wGQPnpwUWn67eAbLJEB7rZ0qAPQ8QxpLXb3
	WLZCypkWdemsZlI+mHPqLAQC4QiMvky9fTWXiIrVb4SGb7ulsrL36M/jwmsM8STX4CNRUc1FxZz
	kduLazwkmN1z0ML9gohKsJVt8RD/EI6QKcNz3c54/ag8m82/A3U0PSZYMSW36Dv/5hQ==
X-Gm-Gg: AZFdTZePUYfs3tOY0PwsR/yYK7ec8uv4Bkk3eOTEDZYMRU8+6dwDSqzL3uX6F+SRbbR
	WeeWsipUIewRjdIbi6ymzSuApLDl4APOxLq27TvJRTeaqFo0e9Cm2qs2gLJajOk0F47+C6x6pn4
	MMJEZYTTRrTROO5qpmZbFC3S/sev/GFLqtFYxfNUsBwKExsQffQE5DweNfQnaf5S/wxCrpV0F6T
	fnSdDxENrfLF1CUvVl8KdE5V91gVWLCvw4qVfh+BZQkEptyjarHNROvNTs2k1CaktvczGOB3RIz
	KC6XlQqUgrDmiELzuk8TdTswUK7wJGO3Ia6qmgg02ge+nXd4Cw23DxgQssybhY4vxt63GNZg+Ak
	Kl9HmcStDnOvd3bBYcN5Sp4/8sa8r2PiiKJvVKvT7tFFehDEHucO6baadZZEHiCIJPO//do6zbB
	s=
X-Received: by 2002:a05:6102:f84:b0:7a7:19aa:f0d8 with SMTP id
 ada2fe7eead31-7dbd25b72dbmr387502137.37.1797408257337;
        Wed, 16 Dec 2026 00:04:17 -0800 (PST)
X-Received: by 2002:a05:6102:f84:b0:7a7:19aa:f0d8 with SMTP id
 ada2fe7eead31-7dbd25b72dbmr387480137.37.1797408256836;
        Wed, 16 Dec 2026 00:04:16 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:16 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 22/25] ASoC: qcom: x1e80100: register WSA speaker thermal
 zones for speaker protection
Date: Wed, 16 Dec 2026 08:03:20 +0000
Message-ID: <20261216080323.19893-23-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: SQ250LnMe1A1k5y_b4iJrb1I6wstTYHe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX0+W2R7vPXJ+w
 xWbrhtuUHlCie5NGyUAGOgdjPKQspa5eGEkdX7g028hJ3/TkM9uVY4vnvCNbKC6itc5xzuUADBd
 0nuD01GRYObMHt1Npi5/gimnEPuRZR8=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b224602 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=OvuEwESikzyZ2nAUfTIA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX4TjLf3tUV+56
 M7ZC5c4+UJfwT9PPwga8wsMG3TA94cth8dgao1kb7EOReh7MKim1gXYNRJej+QnEUan7iupEoe/
 SmmUKt+5v3TxqkISVeakU8bG7f5g4yO5aZitwPo7CkicRXO4akMzzKmqPiWxdqF3dOlUY5qs3Ue
 XLGA8p6kZYEHvIGztLPZnhQ2f0MChWQoD/hoxbK9sr5aWnpVsMkxnmCEPHgUZ4x/v4yZCEE5yO/
 xsRpZVsP+EyO9uFahMwT2/qNHtnlJkTW10jbpmZiviuUqZG4/9uLPQwcI1TsyliRe21kpNyOWRl
 MJfk750e8ZuLMRaI71QCEc/SxQyF2R9RQBWIM4PHLfaGb1/sVs1jAP8G8WwiJVuktvBd5ctMzmd
 x3PymWvDn6HQTVIG2wYGD4MCft2B8VaI6GUZVnBSNLFsfk0Vd6GywPBt43jnGWyczDUn0/rma6J
 LSHZaz3b92ZY+lNYLlw==
X-Proofpoint-ORIG-GUID: SQ250LnMe1A1k5y_b4iJrb1I6wstTYHe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: Q3GQ25PQSQQFKMMHLHTPAAGZT7M4OKG4
X-Message-ID-Hash: Q3GQ25PQSQQFKMMHLHTPAAGZT7M4OKG4
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:57 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/Q3GQ25PQSQQFKMMHLHTPAAGZT7M4OKG4/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Look up the thermal zone of each WSA884x VI DAI on the WSA Playback
link, in DT order, and register them with
audioreach_sp_register_speaker_map() for the "Speaker Protection T0"
control. A missing zone is logged and leaves its slot reading 0. The
map is cleared when the link is torn down.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 582136b39fef..18c0265d2fc6 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -6,6 +6,7 @@
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
 #include <linux/spinlock.h>
+#include <linux/thermal.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/jack.h>
@@ -13,6 +14,7 @@
 #include <sound/soc-dapm.h>
 
 #include "common.h"
+#include "qdsp6/audioreach.h"
 #include "qdsp6/q6afe.h"
 #include "qdsp6/q6dsp-common.h"
 #include "sdw.h"
@@ -162,6 +164,49 @@ static int x1e80100_add_wsa_chmap_ctls(struct snd_soc_pcm_runtime *rtd,
 	return 0;
 }
 
+/*
+ * Register the thermal zones of the link's wsa884x VI DAIs, in DT order,
+ * which is the VI channel order.
+ */
+static void x1e80100_register_sp_speakers(struct snd_soc_pcm_runtime *rtd)
+{
+	struct thermal_zone_device *tzs[MAX_SP_VI_SPEAKERS];
+	struct snd_soc_dai *codec_dai;
+	unsigned int num = 0;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		struct snd_soc_component *component = codec_dai->component;
+		struct thermal_zone_device *tz;
+		struct sdw_slave *slave;
+		char tz_name[THERMAL_NAME_LENGTH];
+
+		if (strcmp(codec_dai->name, "VI"))
+			continue;
+		if (!component || !component->dev)
+			continue;
+		if (num >= ARRAY_SIZE(tzs))
+			break;
+
+		/* The name wsa884x registers its thermal zone under */
+		slave = dev_to_sdw_dev(component->dev);
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  slave->bus->id, slave->id.unique_id);
+		tz = thermal_zone_get_zone_by_name(tz_name);
+		if (IS_ERR(tz)) {
+			dev_warn(rtd->dev,
+				 "no thermal zone '%s' for %s (%ld); SP T0 kcontrol will read 0 for this slot\n",
+				 tz_name, dev_name(component->dev),
+				 PTR_ERR(tz));
+			tz = NULL;
+		}
+		tzs[num++] = tz;
+	}
+
+	/* Also drops the zones of a previous bind when none are found */
+	audioreach_sp_register_speaker_map(tzs, num);
+}
+
 static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct x1e80100_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
@@ -172,6 +217,8 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		x1e80100_register_sp_speakers(rtd);
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -220,6 +267,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 		break;
 	}
 
+	if (cpu_dai->id == WSA_CODEC_DMA_RX_0)
+		audioreach_sp_register_speaker_map(NULL, 0);
+
 	qcom_snd_headset_jack_cleanup(rtd);
 	data->jack_setup = false;
 }
-- 
2.53.0

