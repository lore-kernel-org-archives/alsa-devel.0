Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD353606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=OY5diaoY;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SGNliJtH
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6D4C860283;
	Wed, 30 Dec 2026 17:36:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6D4C860283
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648606;
	bh=pTE0p8SQrAhpSI2XSstcl+oINBE+iKXRmPa2TfMs1k4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=OY5diaoYC297jJvUH0fJqOWNqL9qtvB8o8BpPraMaZb/W9jH6eRFmvUXFL2Z83Yd7
	 +5eosxmpNWy8t18plUWu55PWUZ6zg89vODeWtTwmIOQWIB2SqAVWOMmJGqSWeEoSo3
	 ux8b99bsovrlQLED54aEq/N8CVCgiUTMN9SaT/xQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 55774F80634; Wed, 30 Dec 2026 17:32:25 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A2CE8F896F2;
	Wed, 30 Dec 2026 17:32:25 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DD864F80538; Mon, 28 Dec 2026 13:50:56 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798462256;
	b=IsP4Y02jApb3TtwcMxxZAaIcc8zD9U8MWvWIyycjQALnisStBy0fSkHrYtsFSHYs4RNS
	 mYD3/qKF+KQNgGhHwajH+/G/vxMyu9abQgTO5hy/e9cOnBD34eByFAMdCyfYn374CyyaK
	 03PP3rKio3T5USE3UwBsB6r1Jg9WZQYj36By4nhs/JhjciK4YxWxcjCubJHj/0iPZo17t
	 nPFBWNSG3TdnyhVLG3bWJCr47QUJbN7htJhq3+VbWUBmKuWIWRxHusrNrF/You55DsU3S
	 pCdGQCFzcMcS4k/445/EFbP+7lDPmiNnSApZ/moMrRQMxXIwClx6I1q2bnFPIFCQmlQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798462256;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=pTE0p8SQrAhpSI2XSstcl+oINBE+iKXRmPa2TfMs1k4=;
	b=YFVNllFYrNsEHgqv/grKJONxF/fVVUekaHOHq4vBUKheeNM26ZaVoWq8J4Hx94XPd+DZ
	 xMIqSted5Tmw8nDnnloQhZctN2+tlZ5zsKnx3DYUikTjVQBC8PRPZ72ymlJfECSl3uU5K
	 4cezP5Xo31dCCPDi0z9u8OlWZEanLEruPTZM9i+4aWFcEpcXhV//ai9eTIxj4cIhEcNj5
	 pFKRGjckytjxwseDJ0U3UkYUSX1RO6Z6Th7hkI3qqdgkYHfv+wN9rmOs+uBavp/Vhkq1V
	 zfwZ6RV6E4NZacIPl9fCdl0DwVsZxQMkxU6wH0/YfdmUEjLxwEZ9cVtfBV24MgA1F/Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=SGNliJtH;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A9065F8025E
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 13:50:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A9065F8025E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=SGNliJtH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uX
	safUQq0di/0+D7EfDgO2xGhufvJIsZEg/NVhCvV7I=; b=SGNliJtHDYVKHm1oQd
	XXINhl5MZcpSOFZ1md8rOYekvI3vRW+h0lHGIrZgGvp7AhRPO+xU0ubVj1YNT0dp
	J1Y5EBfCkJUKu9tqJOXxnfG38LCpciuIyso15MfqNCqyH8iJoFgFaC4BNSlbadUI
	N4RZZBH0CGE33DbFf2jRQhV+4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id
 _____wDXTqIpWzJrcO1_Rg--.48620S2;
	Mon, 28 Dec 2026 20:50:50 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	i@seaslug.moe,
	j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/4] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Mon, 28 Dec 2026 20:50:46 +0800
Message-ID: <20261228125046.3955-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-03-audio-cover-20261228@163.com>
References: <river-03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDXTqIpWzJrcO1_Rg--.48620S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GFWfCw1xCFW5Kr13CrW7Arb_yoWkJrcE9w
	s7GF1fW3yUWrW7Z3Wftw4UJFWjgF47Za48Kw1IgFs7J3y8Jay5J3Z7twn5Wr1ku3W8Wr45
	Kwn8Xr93Ga42gjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0gAw7UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wtITGsyWyu0QAAA35
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: DMAOK7ICCUBGMH3DKHBM73IG62P5IA6M
X-Message-ID-Hash: DMAOK7ICCUBGMH3DKHBM73IG62P5IA6M
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:47 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DMAOK7ICCUBGMH3DKHBM73IG62P5IA6M/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The capture snd_pcm_hardware advertised rates up to 48 kHz while the lpass-tx-macro already supports 96/192 kHz and the WCD938X TX rate mask includes 96 kHz. Raise the q6asm capture snd_pcm_hardware rates/rate_max to 96 kHz so PipeWire/WirePlumber can use the default 96 kHz/24-bit target for recording.
---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 44a047f82..3c7829d9f 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -98,9 +98,9 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_capture = {
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =              (SNDRV_PCM_FMTBIT_S16_LE |
 				SNDRV_PCM_FMTBIT_S32_LE),
-	.rates =                SNDRV_PCM_RATE_8000_48000,
+	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
-	.rate_max =             48000,
+	.rate_max =             96000,
 	.channels_min =         1,
 	.channels_max =         4,
 	.buffer_bytes_max =     CAPTURE_MAX_NUM_PERIODS *
-- 
2.43.0

