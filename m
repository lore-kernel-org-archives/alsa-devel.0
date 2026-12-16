Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD31D606A690
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=uPQHIxsT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZnoenB0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jhBWEGTE
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id EF8FA60264;
	Wed, 16 Dec 2026 18:06:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz EF8FA60264
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440775;
	bh=0FtPBHX3MZF3J9X/THuGIcQEFgTsIfJUNmOPKsZi65o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=uPQHIxsTlXbJl0qVk5Ving91VC+HlH1288pVSgwkqj0HJXz98Ym8wm6IOJy4qRB+K
	 aj2bAa+4TRuSXy+HKWo5rygx72JRk59FkCyHFSF6EQiXfiRS7XIPG0vFscvVel1Woz
	 hiqdeGp6dYB7U7Ed80403KJ0D40SLA7i2l7Knnx4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AD191F89722; Wed, 16 Dec 2026 18:02:47 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 95CBFF80759;
	Wed, 16 Dec 2026 18:02:47 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2CA12F8055C; Wed, 16 Dec 2026 09:03:54 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408232;
	b=CObeP6Lzdu7HcPTEA3GzM3CPJj2E79HZFT3oFBW7pUpwb2WdvUkTbkoIFUDlO9pjAPVC
	 8hUUG7XYltNBRAXMx5ymlf0dG7u163AveAsT5gr8DY+V24J0Yyxs6EwUGecjKsl3GrR1l
	 yefYCpuga+s6/6DtVseTUo5yumuzdZ9bAgGoaHxlc2X3qF+FIGnVrXzcreOA0puFKkLzV
	 +2NkraUU2PbymFxLx930h/9CZAogP6NGxGsMN5JDw3iZBAsbpUTBadxz8T7U9VdPCoe5j
	 ezaQmRvHTEvFKhFDJ6p948tHlatNUZeL3CYgqh8ydn+3Q9IUe8eNzXXK+lJBSWtGruw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408232;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=0FtPBHX3MZF3J9X/THuGIcQEFgTsIfJUNmOPKsZi65o=;
	b=mBBbET4IpkWSVNT8petUufoFdr3LUPeVLz9DNCMe/mYl2WRkGpQpclYxLdjdiZxx3Gwm
	 aQ7OI0jw3t/mR2iWS3eSHu9vzNBFLMUzqTZyYzi2NdbIBeNhq7IBdo1zwhmkAlvFoy1w4
	 my2+imkNBjGKffFyg8UHojgFhKWbNdkW9dTviIiBGOQBQeLgSRGgGdnqYw6oQshxnscwi
	 +8XPLZnTXrOp9Z9iknOWuUT3wpc9cfihjeKoT9nii85MJdvPNzXNNLXYKCpoz8dETtZTd
	 naTpLAHhVVzTFMoCKthc9Sw5JlOYBjT07hcKLkx+uPiEuAFl12/tlj7115JwUizDFOA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=FZnoenB0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=jhBWEGTE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id EBB5EF8001F
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:03:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EBB5EF8001F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=FZnoenB0;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=jhBWEGTE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG2U0VQ1861654
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UnvI5gRP6W5
	+mOM3togEdPtEBHaybySo2wCE5nU7Xco=; b=FZnoenB0SCTdDiQDNoSBQN1PA75
	OCDku3qCEjNvo6JF8L3YL4Cf+zF3RSOZePIomCUqR1lHmwtaegh/wwTvUS8DM7E4
	hov2THMhvRqxjwTfKQ4KhOmEqnCN6wYWejCtkTFgCW4AIm3blRLgI7Eg0SfxZ3aK
	ELxX3kEfbT9qlIIWxHkNaAVILtnLntRuJeXkGX/3SLdhheFrm3D2oCFpW5Gihybb
	s/X/oW+kmtB0YLKjCvEyZkARBvpT0riXJli1A2xZh5pdP1NpkpAljvECP/2dUhwQ
	JTj1Xh2xdWbV4cCClr8wOfZHtlzFJyWjN31pxmLjI6EU1dUB9J7axJJ/3Cw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftnak-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:48 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-9a18500f038so84953241.0
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408228; x=1798013028;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
        b=jhBWEGTE36Wv20CVFQb8R4x4Q2WgUuJdTVuajedSGPhfSL1XTi0H9GqSteuvY5mbqA
         GzFu+DXV4DkqrJgelHF0/Nqx5LIjLINv/9i7O/EGHewUW6XR2UeOastCfEQqo1X7Fx5l
         YJgQXqEZpzZQx16yGAoLPCHRkxK2/jYnRf93V4lj6u9gypncSq5EDoLWFmYhlhrNHSFC
         6/87eve3qrbKlaZOo3ONi+uz4V8TQSk2gvqnWRKNYMlKSGBlowaXLtivgXkrHteVjy/x
         90glNekQ9NowdY9cGvjP95ufjMkzDJkfvBHRyEGpLwbTBo9GkU+4GjE4CXpupZg7dFki
         8VgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408228; x=1798013028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
        b=ShZcza2GZTQzLkdoTzF+IbCjOxaashvHv1zbQPdggJBb036+1GCN/KHKo0EADGopST
         rUV4KKY45M5iHWInOhfddGYb6Qx5P8+6VfPPmoV9vf/mUBjHI2xhTNlrWoQb/Rh+lSoi
         dH6gSXji48JRqMNeJyVlpo07/HsJnWQ3bey2OxcXRzR++rqKIH+eohbl6WHSh56PdYx/
         QNm4lMech5XAeW2+0jEnswdn0pwa4pLmvTdaMP5bM6J8V+qx/w0E+mt8pcUxf5oKkflF
         u8MGsb7/4PObCj9hvbDFgN0UD9YlptmhrjNQQJqYFOZJchOZTcJGHdyLOzSyxfVW+HRU
         mqAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHAtdeQNhYfyuAEr51jC+7eRJHUiiqcyTVQ6aHQxFWNQfNWEyGP2uWfZ5o946ieZL1wcVFKAt7G95WK@alsa-project.org
X-Gm-Message-State: AB4q+uGDQWidn8ZLDcW6D1jRqyfKbbTG8/W1i9n3eijRAohDtEnlTseD
	etGRJ4LYLxw9jJlvLvA+NhK7RLAKJpIwmowiA0OD79WSjG6syDKaRXULw0s8AInKpbqJOZhusmi
	4izG9PIW0j/8kTX8s8Q7uwAc4s/NTkxgqDg0lxoKUhIZl3I6DxRzpPOrxFltu3nVikQ==
X-Gm-Gg: AZFdTZcBP8ItPyGbHoLlra718Fdy/2q34ix89gDCa/LnmHv7gj/xKjLVRUt1forjYca
	Yep0PAoHMieGYw68iYJnsJoAogkOCCSTxtLknVao9mOMGU3edx5tguC6cVMtvbDbBYSVoMOGSwX
	zUjgQ9zW7vJ6ZXRBQrTbm/MjUI3ynCsBT76m4/97/JGvLqUFyinXnmgLdMWqVWjHSRVcXm9LtyA
	NvcnNzyRBYto3lKpzBh0YTAf+ujNpLaOibNeQH++Dcg1HsNUoonuqM8AheoRMNCHhcCgBGm28KO
	rdO8XHMCZOJw8IpHw26juF4xwLdK3U35biIzTz3Wrfzx2sFX51mIpM6nszx8WNOzhd7cF7YnPxd
	4P5dr4JtuWkKS5+yhHBrotB/0p99vRMpV7KJnyw3yTcsv1fuN2ilsEdsoYHHUz3Z47DTinpqHZx
	s=
X-Received: by 2002:a05:6102:580a:b0:7d0:57e3:d480 with SMTP id
 ada2fe7eead31-7dbd019e9fcmr1050058137.11.1797408228093;
        Wed, 16 Dec 2026 00:03:48 -0800 (PST)
X-Received: by 2002:a05:6102:580a:b0:7d0:57e3:d480 with SMTP id
 ada2fe7eead31-7dbd019e9fcmr1050055137.11.1797408227749;
        Wed, 16 Dec 2026 00:03:47 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:47 -0800 (PST)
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
Subject: [PATCH v6 03/25] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Wed, 16 Dec 2026 08:03:01 +0000
Message-ID: <20261216080323.19893-4-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2245e4 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: n-HmYOSV-hvycR3YauNhj0a7Pw0TM6Bf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX99hly8oGq8yU
 +Xex98qDjj4oObcw+roqX2mNPXeBA+A0sOfM23GyeGeERbPhStAQWs3kaTm9scCfid4m39oVrDl
 okGg++p1nb+GUb1h1VPNoluE9+WD5yEw78EfPZBwkVcaYNtg0eoagVQbo2HThW+y5nP2GekE5aa
 vW81cCgsSZfYtbqBmHG7ISNIbt6bJto9KGaKXTjP1qnydg/F8c6YGUeQumYlGjxky0RTHbuPGrz
 bZdQye3HuDJPZk5xstsJ3NlezmKikc28Z9eR2ZcBg9vmLXTVEE4Uq+fgS2Og5HUN+Du27lg/I2X
 3T4CgKosLuuFvwe47AuggRW8j5oyjpSsFX8l6z7d64Res8AG25IKkuUTX2AM6D/gK2GJhdkK+S7
 ZFAUGovGX3/WFHrJxBThridMZC96mIibLR/jLQ57wv2SmZJOBjb0Wqd8coaiUH+b4sxWA3NCKf/
 rrq/NL7ciA/2e4GQ6hQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX2jOk8ICUbJ+y
 p2dimiMK4UQoLzAqAI5PjlD2b7qmWJ1WIph70vMOXAe91/Wi+ZmwC/CJoMeMPrdIxInMF7446gH
 2OLYCWFgA7byXKGJGiF+6SYjambxI98=
X-Proofpoint-ORIG-GUID: n-HmYOSV-hvycR3YauNhj0a7Pw0TM6Bf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: O7DO6QEX5GOQ6JCQC6GHK5XCFL2QFL6D
X-Message-ID-Hash: O7DO6QEX5GOQ6JCQC6GHK5XCFL2QFL6D
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:16 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/O7DO6QEX5GOQ6JCQC6GHK5XCFL2QFL6D/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 6db677df91b6..9c61efbf1840 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

