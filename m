Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3919606A322
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=AuueOrt0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hIVv/0XP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V969nCPj
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 46F5A603D0;
	Fri,  4 Dec 2026 20:47:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 46F5A603D0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413683;
	bh=HkBHP7jhkkZFKPCwhWuSWztJrNm1udqeRQVguRK1bl0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=AuueOrt0WCusFUGJ5jxqKbmOp9SdfyyJelZwy0dUwpwT33WEQ9qBmyeGx8Ql8m/sr
	 iAeuipnnkQLNuaokaFuHsApCGF8sTlIj0B4d86t70Ox1HfKOyCuyYE4C1Ir2W9wjLu
	 nhJMiiCHsaC4cddvDyK2Lo8Io1uLjwCay40I2RT4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id ADC41F89755; Fri,  4 Dec 2026 20:42:50 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A7C8FF89762;
	Fri,  4 Dec 2026 20:42:50 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 985EAF805ED; Fri,  4 Dec 2026 12:32:00 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383918;
	b=rkzHdXJteIvtGOkL8Gk576I39cByhBlenodSxId/8O52DZj9/4x/aSbJ6UnKVZn/qH/a
	 KEWe7xwE8wLKmT8iZscoQLbnzYgGZrzmvawryD9A03VRDoEbqREJarlSQKxV7s98XkjUt
	 /ROsk13Zsq60+bCjO4IeQyLJBXVZvSyPefiftdSlYpc8JNusz2+iwU/dSfNYU6Y6UYE9U
	 m/08YrbxPupcd+SVu/Hq+naA5wx0S0uYVC1xDMSFJkmiQjwBAThynHg4qrJyekCcD8YDW
	 Nnau3wUb/ITG6lmfGkrop2RkGCXi8rp1uy/txxTq2skkTsuvQV61DYtHtOSBXYa+5tw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383918;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=HkBHP7jhkkZFKPCwhWuSWztJrNm1udqeRQVguRK1bl0=;
	b=i3jnkwERxKsgEWn005RQZhYbzLg67bAJWKCMrRzLAj63WrKP+yAqCt4IZIwLey3kGrwk
	 wDp/YWk3z93nSp7T06iA/p0zfonNvsC/SPMThqIBDKPZ4sSMnpNffdwO4C22c0lTvAIA2
	 IH0FcsYnJkqjCSpNR2wXJJZbJez3j/8vdx9lobx2aocsHWgJbESd0BOPweuuWA1WC9spf
	 RCFQ6dSg/9U47xM8JoF8482pnxOe14xbkTcrt2ylxS0ruQbrUdKp6AaRew4ZVJ3BUef9o
	 sQVqgvDWJnD9QKN6duMgF0/WF0ddVTgYkmMFg/X/OYznpgLclVPK2BhS/TIXpdnS5PQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="hIVv/0XP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=V969nCPj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id F32EBF80587
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz F32EBF80587
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=hIVv/0XP;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=V969nCPj
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIcgo2471550
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=itZTiAPfNQT
	kSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=; b=hIVv/0XP+cCculzcSqdCrtKvRrN
	DYVyPXDQZd63TG38RYVkglAupa9RLgkUxry71bg4IqiBEiX+dH+NIMnud0ONY04p
	l4mABoAKUCDUPmA+iGq5N888KRoBrrHOpPso8+9exVpqFHLY9rzwx9d9OTgI2liY
	aBZKTedQDFzHJGgN3Bb669Vm16mcFccZCUAf9Q4eMrVtp8SA2vwjC+94AgCOuLu8
	CyhXoOvl4lNdLl9TqVV0o7OZOOVeX7+jPfquJrfbdMLvLxeuJnF3RiEqlLOCg4nG
	zN7BO4fAB93WFVSwFX4vqDQox6sZ0NC6vaCs9xVeuFcUZvLohoAxf7OeBzA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs496-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:55 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7cc01d48a1bso1485963137.1
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383915; x=1796988715;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
        b=V969nCPjR23i2Z7FatKtSC5v+0JqDx/TlbL7t/20BpSqLDKkAKcmIMMJsGYCjYhyF6
         stjMW6+Ma93S2Efd35alE4kr5qj+vBg9Ha62WijSoFdtAeLseiWYQBmAm0SC/LS4fViz
         o5KXFOLKiHjWvQWao6Zln8+B81PGTcwai/uqO7MWJRFGggdhTuk9WBa0usZdcnXyf6sq
         /cy9HmwC+2Hiu8f3j2XRYZJYJnJ+s7iEI7D6qxV1IkCaFngOsxv0lVqiW/P6n4PajM7U
         /83wEnUmM5shRb4vgQvs+Htq18stIbcHuf8Ik6jO75bsp1HMHr3j12sMvPjYErK5wGNg
         f4Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383915; x=1796988715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
        b=pVyMM8fkMfQT+Cg75l0GVrZYXCJswHnzmr4hUr0zImeSWwEbhFdsrAWGdQFOqjbCMy
         reW0dRT7GrlsERNSAJAWPePQAKzdyvBeLdnmRW6CdHItsXUBiJicHyHLrcN3pEzQGFAs
         1WLw7gslfXGHzZd5SGFppeIbXpFXyit5l2WWmrsR46rXpB1+7s7yozMmeh4h4rZWeOSr
         IcPtxRLovlw+wu25yGBRUVnhjaoJKhGAex24VNwsmw1bTzBXWIO+s22R0KuTZ7XAQdkm
         xpc8bmJniU3vVmR1mPpn0kV8LeIPRiXPA2HSw1bZ2D8ASFsj98KxykE4cN9uwhlNNT9F
         jToQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGYeB8Ul0vZl8iFipfyFFZbpOjv9Spp4uoavGJsy18sBmhU8yvwtSN0yUsJjPTi2WRYOBz3aKI1NCDK@alsa-project.org
X-Gm-Message-State: APuU4Z9OdqKXD3HspptqOfn5aKwQBHYXDVq8A7ce/aHgvQOgvLhOQDV7
	UDCueeKTe8vrqkqsfa1tz+LPlHl5f4WOx0eRit5N1B7LT7RJAgqkzsh32KhbgeOYE9rreeJMSVq
	HPByW8vJU4FofOcaVEeQu0w7R+MaN8wGTKSIJXrbZ/ttk+Cbc/yoyQLBjsZ6GLVSVBQ==
X-Gm-Gg: AZFdTZfs19phhzAq7F4InMUzpEXcjh/R4OhlvA7w+ZFGRaRLyfkYVso6+YLtOZDG6IM
	Na3r32lvUwaD+JRClcQNxEVKSqW/L+BLl0GeHJk55VacmZJlo+qYUqrNribkKJ94CtfsiLi0qFN
	Uz/00Qx6VSloUVXp7B9JOfHPFpOLU5q2SZ2FkPfwGjbeWqlkqwAgDm8kKGdJOAeonuR9uM2cdyv
	+yULRo6P04CXO4aBK/Lp13foUzKs++p3h5USw+CMbRVqRjDlaz2qu3Ry2MmnUeu6jumNgjIBfIf
	wLM3AazXq89HZIszndoOw6EFICx2vmZjoitE9KwiYxeF25nIzlJmCTZGizqk+SyqbkZcGYygDH3
	Q1xml/Jjq/pNtfHorteebZn7sFkI48zYPkRVdudlYipSZQGNvK/sq1vfa0UmwA+E0
X-Received: by 2002:a67:e709:0:b0:7b1:3ecd:3d8d with SMTP id
 ada2fe7eead31-7dad698cd13mr3467725137.7.1796383914557;
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
X-Received: by 2002:a67:e709:0:b0:7b1:3ecd:3d8d with SMTP id
 ada2fe7eead31-7dad698cd13mr3467688137.7.1796383914050;
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:53 -0800 (PST)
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
Subject: [PATCH v5 21/24] ASoC: qcom: x1e80100: register WSA speaker thermal
 zones for speaker protection
Date: Fri,  4 Dec 2026 11:30:57 +0000
Message-ID: <20261204113101.1141644-22-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a4ab cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=BeOsmZ0ll0ga6f6xTaIA:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: vNGmRlneVmerTe_nhGltVgT4qAIK1qAd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX/WnVUz350/aj
 hM7HyI+eh8lje2TTauBOb+K1Nt6ZVqRwk9zWyMCm5OzP6QK6nN6Q+AwCxCkp3HmnudI2lZUYP0d
 whZ5krYiEXBLJHFUPGWaWc5oIjswd+M/rAIaUXlDUmdmAdwUCTW7mpViFCYJ7w0hNL6upe6TGRf
 eFUZDxeQ1wTgnsKLbQ/X3mbGuqXzyCI8Nj1azUZg4auYyucd1EG7PnvaYsv8YEIlMencP0HA+Mq
 Dtu+OOnVgBMHTEpY9+/wZpoRRYslGOiNBc5aauUzKJ88L7Kmm8/gNENO3G+cw0mw7EuSu0TcSMd
 qEMg7/mL6L1DkGEWEs4wUF6Nz78yBd0hdxScTxWgT1Rw/k+0Vm0nqbGfCOiKt/tJWa5Id+eDXz5
 SHSFgZ6u7YbsMuHMSyPMB4aFthh/UvBrY25yHtuypi1RwWAqJ5UOym4yPkl5rnaToDzk08yNCu+
 oR3q+YvLGh95wGycNBw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX7F8BGrigc2wx
 maiOK0dVj3Oz0tUTV7GKZ6mT5LdLWqfXYsJmvRl2Otgxaubg1VxzMV35MU/NS5pxyal9EmNmgsG
 enItJetvfY0b8L3OkAXJcTO4xE6847o=
X-Proofpoint-GUID: vNGmRlneVmerTe_nhGltVgT4qAIK1qAd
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
Message-ID-Hash: 3VEPTXNYUWLG2OLTGDIXXW6B43PXH3DS
X-Message-ID-Hash: 3VEPTXNYUWLG2OLTGDIXXW6B43PXH3DS
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:29 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/3VEPTXNYUWLG2OLTGDIXXW6B43PXH3DS/>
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
 sound/soc/qcom/qdsp6/audioreach.c | 13 +++----
 sound/soc/qcom/x1e80100.c         | 62 ++++++++++++++++++++++++++++++-
 2 files changed, 67 insertions(+), 8 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 166ce59347f8..cf30c18fa25f 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1731,7 +1731,6 @@ void audioreach_vi_calibration_event(struct device *dev,
 		sp_vi_r0.state = SP_VI_CALI_RUNNING;
 		sp_vi_r0.num_ch = 0;
 		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
-		memset(sp_vi_r0.last_state, 0, sizeof(sp_vi_r0.last_state));
 	}
 
 	for (i = 0; i < num_ch; i++) {
@@ -1806,9 +1805,6 @@ void audioreach_vi_calibration_abort(struct device *dev)
 {
 	unsigned int i;
 
-	/* Back to Normal before anything else, so a racing trigger is clean */
-	audioreach_sp_finish_calibration();
-
 	guard(mutex)(&sp_vi_r0_lock);
 
 	if (!sp_vi_r0.armed)
@@ -1838,14 +1834,17 @@ void audioreach_vi_calibration_abort(struct device *dev)
 	}
 
 	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+
+	/* Edge-triggered: the mode auto-returns to Normal on abort too. */
+	audioreach_sp_finish_calibration();
 }
 EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
-					 const struct audioreach_module *module,
-					 u32 mode)
+					 const struct audioreach_module *module)
 {
-	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE, mode);
+	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE,
+					 READ_ONCE(sp_operation_mode));
 }
 
 static int audioreach_register_events(struct q6apm_graph *graph,
diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 745975574658..938d444f0e4b 100644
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
@@ -162,16 +164,63 @@ static int x1e80100_add_wsa_chmap_ctls(struct snd_soc_pcm_runtime *rtd,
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
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_jack *dp_jack = NULL;
+	bool register_sp = false;
 	int dp_pcm_id = 0;
+	int ret;
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		register_sp = true;
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -204,7 +253,15 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 	if (dp_jack)
 		return qcom_snd_dp_jack_setup(rtd, dp_jack, dp_pcm_id);
 
-	return qcom_snd_wcd_jack_setup(rtd, &data->jack, &data->jack_setup);
+	ret = qcom_snd_wcd_jack_setup(rtd, &data->jack, &data->jack_setup);
+	if (ret)
+		return ret;
+
+	/* Only register once init cannot fail further, so snd_exit runs */
+	if (register_sp)
+		x1e80100_register_sp_speakers(rtd);
+
+	return 0;
 }
 
 static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
@@ -220,6 +277,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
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

