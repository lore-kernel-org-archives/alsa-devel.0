Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD22606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=jcROOnIy;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p2KROtyX
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B7C8B6014D;
	Wed, 30 Dec 2026 17:41:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B7C8B6014D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648914;
	bh=rVryqCTtaFZTse2QEFW1AsW2zOGhBNeqVt0YYxPhvso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=jcROOnIy6H8SDXjihSH0sZuIfPfNFRPyp52KQmbYnlO5E++AHdxu2WOBHWrMxFaV1
	 90NtLeYbWVVeVGzEk3WXYOAzEjaGDxgcDMNNUJ07T/vz/1y3SUBGNTIkQgbgkRbsHR
	 NkhfwFjugD3TRWT/WRAEHHMySvxEfs/iMkJkWLZI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0165AF89901; Wed, 30 Dec 2026 17:33:17 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DD984F8990E;
	Wed, 30 Dec 2026 17:33:16 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 62792F80588; Wed, 30 Dec 2026 09:58:19 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798621098;
	b=WtQx8LDh/3dMrQRNQVoNrvSKASVXsbyB9qZhdUaKT0b8psDNEzn+6h8I0nu8l1t5qsor
	 W3PjMzN70Q44+Vqwb6vTO5/IshNQvB3T/RgTlJx11pNytkoGMttmsNJ4qBTBmCmZSNeAJ
	 nZIc+JV3UEGNRWeRPEPaBOe8uQvvioXqdPOv0T/S5RN+/KojmFheNiZgKLeWXrLineIFv
	 q17afDQ4mIU9gJwawj+3odZ1OjasG1uOolGXAqGIlXiTBl08lCb1nl5RaE5Mqf0EzP/4Y
	 WqbGmbgJIJHrBuJyQWeqfNG10uwQwDyWYPcFy2UuBDssJCTN3Q25FXL3y3NMDubEndQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798621098;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=rVryqCTtaFZTse2QEFW1AsW2zOGhBNeqVt0YYxPhvso=;
	b=enz3WD8/WfBeT0k0g1xLwZwMXKA6ovhTuHFhV2uITqfIIrWcw6tm2KHmrvgZDUQQdgvZ
	 DNKDEveqEt+MQq6UwIV7iz9GovsHwWyrIXePsHGxVUyU7xGg6AifXwue4cbb8AGn5qqa3
	 pHLOvMaBAYTdHMQqJggNu3GvMSRZjiSh8Yc7NYD/QJeSOli9Syv9WQaYgGZnYX20n2FVj
	 52R9TYdbgXfa4eJyVW2M4uPPQEa9Nmp1/neAQKSOOf/G4/NiGVy/w4znmgTMOh3eaAOgp
	 tnHaTtiy8aWXSLOMEQuKZMB9mOFzpgvU8XiEzmGRP7QccFWjjGyPl/ZCAVrkrv932PQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=p2KROtyX;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id EEA85F8007E
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 09:58:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EEA85F8007E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=p2KROtyX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=aEfCP8eTuEcoL5WCEjMVdDqiYCzkeDAS7Oyro9Ynxmo=;
	b=p2KROtyXAXUPxtQxRbEjy7WbrNsWuSRcZ0GUeg0zsPwWYV+U/eKnOCUf5fUJeV
	pfQ1pnUF7cId9/IAi1m6EPp5Zl3es28LIHTne5p6jXC+iBOiIYl+ALPe9mKxC6f6
	YwezI9YeZgvgWCOo3V0xAqKwaIlx23kENXCyf0IQYGchQ=
Received: from NUCI9.lan (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgB3Nz6ixzRrK1TvOw--.58813S3;
	Wed, 30 Dec 2026 16:58:13 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: broonie@kernel.org
Cc: david.rhodes@cirrus.com, rf@opensource.cirrus.com, lgirdwood@gmail.com,
 perex@perex.cz, tiwai@suse.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, rriveram@opensource.cirrus.com,
 yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, i@seaslug.moe, j@metarealtyinc.ca,
 gregkh@linuxfoundation.org, arpith99@gmail.com, hverkuil+cisco@kernel.org,
 sakari.ailus@linux.intel.com
Subject: 
 [PATCH v3 1/1] ASoC: cs35l45: fix DSP boot sequence after firmware download
Date: Wed, 30 Dec 2026 16:58:12 +0800
Message-ID: <179862109227.17600.1832915570683272130@163.com>
In-Reply-To: <179862109125.17600.13250338500916123870@163.com>
References: <179862109125.17600.13250338500916123870@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PigvCgB3Nz6ixzRrK1TvOw--.58813S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrykGr45Gr47JF4fWr4Uurg_yoWrWF4fpF
	sxZay8tFsaqwnxAF1rtr4ku3WFvFyI9r4rGr1jvwn5Jrn8tr18J3W0yF18GF4xWry0kFya
	9FWxW3yfJry8trJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jkCztUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wUDB2s0x6XQlQAA3S
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: HBG7SAJSQ7CUB3ZNQ6VECK5Y4YVY3T3X
X-Message-ID-Hash: HBG7SAJSQ7CUB3ZNQ6VECK5Y4YVY3T3X
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:17 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/HBG7SAJSQ7CUB3ZNQ6VECK5Y4YVY3T3X/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The protection DSP firmware is downloaded asynchronously by wm_adsp.
PRE_PMU only queues the download work, and POST_PMU can run before the
download has completed. It also starts the core without resetting it and
without setting PM_REMAP. On the Lenovo Legion Y700 (SM8250), with two
CS35L45 amplifiers, this leaves the DSP running from ROM: the first
playback after boot fails with "Failed to set mailbox cmd 2 (status 1)"
and the POST_PMU event fails with -42 (both amplifiers).

Flush the wm_adsp download work before the core reset, then follow the
vendor sequence: assert CORE_SOFT_RESET and set PM_REMAP in
CCM_CORE_CONTROL before wm_adsp_event() starts the core. The vendor
driver uses this sequence for the same firmware.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support: both CS35L45 amplifiers load
their protection firmware and playback works. Only the Y700 was tested;
other CS35L45 boards were not available for regression testing.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 sound/soc/codecs/cs35l45-tables.c |  2 ++
 sound/soc/codecs/cs35l45.c        | 16 ++++++++++++++++
 sound/soc/codecs/cs35l45.h        |  1 +
 3 files changed, 19 insertions(+)

diff --git a/sound/soc/codecs/cs35l45-tables.c b/sound/soc/codecs/cs35l45-tab=
les.c
index 6a42b52..e8a2473 100644
--- a/sound/soc/codecs/cs35l45-tables.c
+++ b/sound/soc/codecs/cs35l45-tables.c
@@ -248,6 +248,7 @@ static bool cs35l45_readable_reg(struct device *dev, unsi=
gned int reg)
 	case CS35L45_DSP1_SCRATCH2:
 	case CS35L45_DSP1_SCRATCH3:
 	case CS35L45_DSP1_SCRATCH4:
+	case CS35L45_DSP1_CORE_SOFT_RESET:
 	case CS35L45_DSP1_CCM_CORE_CONTROL:
 	case CS35L45_DSP1_XMEM_PACK_0 ... CS35L45_DSP1_XMEM_PACK_4607:
 	case CS35L45_DSP1_XMEM_UNPACK32_0 ... CS35L45_DSP1_XMEM_UNPACK32_3071:
@@ -285,6 +286,7 @@ static bool cs35l45_volatile_reg(struct device *dev, unsi=
gned int reg)
 	case CS35L45_DSP1_SCRATCH2:
 	case CS35L45_DSP1_SCRATCH3:
 	case CS35L45_DSP1_SCRATCH4:
+	case CS35L45_DSP1_CORE_SOFT_RESET:
 	case CS35L45_DSP1_CCM_CORE_CONTROL:
 	case CS35L45_DSP1_XMEM_PACK_0 ... CS35L45_DSP1_XMEM_PACK_4607:
 	case CS35L45_DSP1_XMEM_UNPACK32_0 ... CS35L45_DSP1_XMEM_UNPACK32_3071:
diff --git a/sound/soc/codecs/cs35l45.c b/sound/soc/codecs/cs35l45.c
index 95763e1..7a6255b 100644
--- a/sound/soc/codecs/cs35l45.c
+++ b/sound/soc/codecs/cs35l45.c
@@ -130,9 +130,25 @@ static int cs35l45_dsp_preload_ev(struct snd_soc_dapm_wi=
dget *w,
 		if (cs35l45->dsp.cs_dsp.running)
 			return 0;
=20
+		/*
+		 * PRE_PMU only queued the firmware download through wm_adsp;
+		 * make sure it has completed before resetting the DSP core.
+		 */
+		flush_work(&cs35l45->dsp.boot_work);
+
 		regmap_set_bits(cs35l45->regmap, CS35L45_PWRMGT_CTL,
 				   CS35L45_MEM_RDY_MASK);
=20
+		/*
+		 * Match the vendor boot sequence: reset the DSP core, then keep
+		 * it stopped with PM_REMAP set before wm_adsp_event() starts it.
+		 * Without PM_REMAP the core can run the ROM instead of the loaded
+		 * protection firmware, so the first mailbox command fails.
+		 */
+		regmap_write(cs35l45->regmap, CS35L45_DSP1_CORE_SOFT_RESET, 1);
+		regmap_write(cs35l45->regmap, CS35L45_DSP1_CCM_CORE_CONTROL,
+			     CS35L45_CCM_PM_REMAP_MASK);
+
 		return wm_adsp_event(w, kcontrol, event);
 	case SND_SOC_DAPM_PRE_PMD:
 		if (cs35l45->dsp.preloaded)
diff --git a/sound/soc/codecs/cs35l45.h b/sound/soc/codecs/cs35l45.h
index 52e87ad..2d3c1b5 100644
--- a/sound/soc/codecs/cs35l45.h
+++ b/sound/soc/codecs/cs35l45.h
@@ -169,6 +169,7 @@
 #define CS35L45_DSP1_SCRATCH2			0x02B805C8
 #define CS35L45_DSP1_SCRATCH3			0x02B805D0
 #define CS35L45_DSP1_SCRATCH4			0x02B805D8
+#define CS35L45_DSP1_CORE_SOFT_RESET		0x02B80010
 #define CS35L45_DSP1_CCM_CORE_CONTROL		0x02BC1000
 #define CS35L45_DSP1_YMEM_PACK_0		0x02C00000
 #define CS35L45_DSP1_YMEM_PACK_1532		0x02C017F0
--=20
2.56.0.windows.1

