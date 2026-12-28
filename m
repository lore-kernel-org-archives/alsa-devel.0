Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833A2606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=nwec65kr;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B+0/3imz
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 015E760272;
	Wed, 30 Dec 2026 17:36:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 015E760272
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648572;
	bh=TWP5Oe7nxBztESnxl+WIU/7PjjdPTYe+9M0Q0NaAEmE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=nwec65krPdyrmBVeOX1mQinTd9EbkKb/eZrrl8PSUyY9ex5ABI0zEaTOcGPfoTugm
	 pxrPx0bxh64lngTFyXKRpNPefZbJ51lq6tZK/2jyTPQ7UznjDVY0/DrjvU2h05nd8c
	 FNvFSdMnevgtMekygGIwMhPX93a4QPxAHoDWA128=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B28A7F89619; Wed, 30 Dec 2026 17:32:19 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 84106F80CC4;
	Wed, 30 Dec 2026 17:32:19 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AF6F1F80538; Mon, 28 Dec 2026 13:49:54 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798462193;
	b=jaNuD395KaA0T1kARWIFA3A0sIdtlAdAEkECEom5xNF4FzvPF2RUJOjSBb5MQVeV75lT
	 5CmhQkqAYZvqvsnRvbUHkqYT7tICyRZ2paDpt19Yr2EOL/JYLtQA/Eflo/0LlMNFAkMb4
	 xY00zg83dGlEPu/gPenyFCF8bjPjq4T9dqb6og+xnZ78ZPZnEmZSDqToehxXEkFhIOU4f
	 /RddYrAjn0bilDWMCx+dCGZbUF2EjoDtyQ3DHmm4KbQmvm2PmRSfJ6UCyWO7GlCQxrCES
	 loZblZFkl9A4Vpmp5A/Gy0Bn8s+3Qpmw7kJ9GZOdJL2ghYp51M3kX16wigGhVkUoxlw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798462193;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=TWP5Oe7nxBztESnxl+WIU/7PjjdPTYe+9M0Q0NaAEmE=;
	b=TShaQUEg7tSzMquFMn9Od/yUU62KaCCqp4omIqqf0HiqUHm7Y0Nva4HGyPLohXtnEJxG
	 7Jk5r2iQ6PA9Gmaf6eXo5gy1dbbc9fbmyZPOCdGCmsQx326MSVt7rs/Hixzi26p75AxTE
	 ++Ne35XJN+0mKjsy5Hpvc8Dae8rR69DTTU3YkXz6dDJJwHmLmzFGvUuW8x4DER4EGJWrP
	 3PGfLrzld04IjCYw8uqGcHmy9Xyyzo62HCc23w/DveYK/9CHGf7eW4blHms/0V4uOEBUP
	 4RaMHPGCUZq7V4GYfusP/A9sQ4nye6SCjTcWgq4Qy1MBg88BKLN/XkFzCdQ+WrOd6qQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b="B+0/3imz";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id ACAF9F8025E
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 13:49:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz ACAF9F8025E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=B+0/3imz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=yK
	wOrfAG4//9v+BjYnZixKhR8OFpqoWmLoIQq9KLpv0=; b=B+0/3imzf/2tSy1lC0
	lj736/vsGQw/JqYdRYUmbGH/pdcRKysYiuP4aw1eYt89jRLQKue9pyRNZvSO3mKC
	tKv1TcbCk082X+QsnEjfXprSmhk6d1PFosC6k0WeGGg7AQKVFHUf2J46GJd2fjVP
	5kBT90vcgvSOaFQ2RY8i413YQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wD3n6nqWjJrFu86SQ--.4807S2;
	Mon, 28 Dec 2026 20:49:47 +0800 (CST)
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
Subject: [PATCH 1/4] ASoC: cs35l45: fix boot remap,
 SYNC and hibernate handling
Date: Mon, 28 Dec 2026 20:49:42 +0800
Message-ID: <20261228124942.3927-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-03-audio-cover-20261228@163.com>
References: <river-03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3n6nqWjJrFu86SQ--.4807S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3ArWDJFy5XFWDtF15tw1xGrg_yoWxAr1rpF
	sxZayUKFs3Xa4akr1rtr4Uu3WF9ryIvr43Gr1jvwn7JrnrtryUXF1jyF10gF4fWrW0kFy3
	Ar47K3y3Jr1UtrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3J5rUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6ws4PGsyWuuswgAA3i
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: WY5WCKYZKXYMA5I77PDYKE2HQU5GRAFZ
X-Message-ID-Hash: WY5WCKYZKXYMA5I77PDYKE2HQU5GRAFZ
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:47 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WY5WCKYZKXYMA5I77PDYKE2HQU5GRAFZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

- flush the wm_adsp download work before the core reset and follow the
  vendor sequence (core soft reset, then CCM with PM_REMAP set) so the
  core starts the firmware instead of the ROM
- add the SYNC Enable switch used by the stock HAL (amp-to-amp SYNC)
- add the optional "cirrus,firmware-uid" property so the two Y700
  amplifiers (spk1/spk2) pick their own firmware
- skip the wm_adsp hibernate path unless the board allows it
---
 sound/soc/codecs/cs35l45-tables.c |  2 ++
 sound/soc/codecs/cs35l45.c        | 45 +++++++++++++++++++++++++++++--
 sound/soc/codecs/cs35l45.h        |  3 +++
 3 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/cs35l45-tables.c b/sound/soc/codecs/cs35l45-tables.c
index 764dbaa35..9215bb862 100644
--- a/sound/soc/codecs/cs35l45-tables.c
+++ b/sound/soc/codecs/cs35l45-tables.c
@@ -196,6 +196,7 @@ static bool cs35l45_readable_reg(struct device *dev, unsigned int reg)
 	case CS35L45_DSP1_SCRATCH2:
 	case CS35L45_DSP1_SCRATCH3:
 	case CS35L45_DSP1_SCRATCH4:
+	case CS35L45_DSP1_CORE_SOFT_RESET:
 	case CS35L45_DSP1_CCM_CORE_CONTROL:
 	case CS35L45_DSP1_XMEM_PACK_0 ... CS35L45_DSP1_XMEM_PACK_4607:
 	case CS35L45_DSP1_XMEM_UNPACK32_0 ... CS35L45_DSP1_XMEM_UNPACK32_3071:
@@ -233,6 +234,7 @@ static bool cs35l45_volatile_reg(struct device *dev, unsigned int reg)
 	case CS35L45_DSP1_SCRATCH2:
 	case CS35L45_DSP1_SCRATCH3:
 	case CS35L45_DSP1_SCRATCH4:
+	case CS35L45_DSP1_CORE_SOFT_RESET:
 	case CS35L45_DSP1_CCM_CORE_CONTROL:
 	case CS35L45_DSP1_XMEM_PACK_0 ... CS35L45_DSP1_XMEM_PACK_4607:
 	case CS35L45_DSP1_XMEM_UNPACK32_0 ... CS35L45_DSP1_XMEM_UNPACK32_3071:
diff --git a/sound/soc/codecs/cs35l45.c b/sound/soc/codecs/cs35l45.c
index 167fabf05..f0e560f41 100644
--- a/sound/soc/codecs/cs35l45.c
+++ b/sound/soc/codecs/cs35l45.c
@@ -129,9 +129,25 @@ static int cs35l45_dsp_preload_ev(struct snd_soc_dapm_widget *w,
 		if (cs35l45->dsp.cs_dsp.running)
 			return 0;
 
+		/*
+		 * PRE_PMU only queued the download (wm_adsp boot_work); the core
+		 * reset below needs the firmware in place.
+		 */
+		flush_work(&cs35l45->dsp.boot_work);
+
 		regmap_set_bits(cs35l45->regmap, CS35L45_PWRMGT_CTL,
 				   CS35L45_MEM_RDY_MASK);
 
+		/*
+		 * As the vendor driver: core soft reset (also clears CCM), then
+		 * the core stopped with PM_REMAP set before cs_dsp starts it.
+		 * Without PM_REMAP the core can run the ROM and never initialise
+		 * the firmware (mailbox commands then fail).
+		 */
+		regmap_write(cs35l45->regmap, CS35L45_DSP1_CORE_SOFT_RESET, 1);
+		regmap_write(cs35l45->regmap, CS35L45_DSP1_CCM_CORE_CONTROL,
+			     CS35L45_CCM_PM_REMAP_MASK);
+
 		return wm_adsp_event(w, kcontrol, event);
 	case SND_SOC_DAPM_PRE_PMD:
 		if (cs35l45->dsp.preloaded)
@@ -605,6 +621,9 @@ static const struct snd_kcontrol_new cs35l45_controls[] = {
 			 -409, 48,
 			 (CS35L45_AMP_VOL_PCM_WIDTH - 1) - 1,
 			 0, cs35l45_dig_pcm_vol_tlv),
+	/* stock HAL turns this on: amp-to-amp SYNC data used by CSPL */
+	SOC_SINGLE("SYNC Enable Switch", CS35L45_BLOCK_ENABLES2,
+		   CS35L45_SYNC_EN_SHIFT, 1, 0),
 	WM_ADSP2_PRELOAD_SWITCH("DSP1", 1),
 	WM_ADSP_FW_CONTROL("DSP1", 0),
 };
@@ -982,7 +1001,8 @@ static int cs35l45_runtime_suspend(struct device *dev)
 {
 	struct cs35l45_private *cs35l45 = dev_get_drvdata(dev);
 
-	if (!cs35l45->dsp.preloaded || !cs35l45->dsp.cs_dsp.running)
+	if (!cs35l45->allow_hibernate ||
+	    !cs35l45->dsp.preloaded || !cs35l45->dsp.cs_dsp.running)
 		return 0;
 
 	wm_adsp_hibernate(&cs35l45->dsp, true);
@@ -1001,7 +1021,8 @@ static int cs35l45_runtime_resume(struct device *dev)
 	struct cs35l45_private *cs35l45 = dev_get_drvdata(dev);
 	int ret;
 
-	if (!cs35l45->dsp.preloaded || !cs35l45->dsp.cs_dsp.running)
+	if (!cs35l45->allow_hibernate ||
+	    !cs35l45->dsp.preloaded || !cs35l45->dsp.cs_dsp.running)
 		return 0;
 
 	dev_dbg(cs35l45->dev, "Runtime resume\n");
@@ -1350,8 +1371,19 @@ static const struct cs_dsp_region cs35l45_dsp1_regions[] = {
 static int cs35l45_dsp_init(struct cs35l45_private *cs35l45)
 {
 	struct wm_adsp *dsp = &cs35l45->dsp;
+	const char *firmware_uid;
 	int ret;
 
+	/*
+	 * Optional per-board firmware identity.  The Y700 has two CS35L45
+	 * amplifiers with separate speaker tuning: spk1 and spk2.  wm_adsp
+	 * only uses system_name (and its per-component suffix) when it is set;
+	 * without it both amplifiers request the same un-suffixed firmware.
+	 */
+	if (!device_property_read_string(cs35l45->dev, "cirrus,firmware-uid",
+					 &firmware_uid))
+		dsp->system_name = firmware_uid;
+
 	dsp->part = "cs35l45";
 	dsp->fw = 9; /* 9 is WM_ADSP_FW_SPK_PROT in wm_adsp.c */
 	dsp->toggle_preload = true;
@@ -1380,6 +1412,15 @@ int cs35l45_probe(struct cs35l45_private *cs35l45)
 	unsigned long irq_pol = IRQF_ONESHOT | IRQF_SHARED;
 	int ret, i, irq;
 
+	/*
+	 * Do not let runtime autosuspend hibernate the protection DSP on the
+	 * Y700.  Stock does not use this optional property; resuming the
+	 * hibernated DSP makes the CS35L45 mailbox reject RESUME (cmd 2), so
+	 * the first playback after boot is silent.  Keep this opt-in so other
+	 * boards keep the upstream behaviour.
+	 */
+	cs35l45->allow_hibernate = device_property_read_bool(dev, "cirrus,allow-hibernate");
+
 	cs35l45->vdd_batt = devm_regulator_get(dev, "vdd-batt");
 	if (IS_ERR(cs35l45->vdd_batt))
 		return dev_err_probe(dev, PTR_ERR(cs35l45->vdd_batt),
diff --git a/sound/soc/codecs/cs35l45.h b/sound/soc/codecs/cs35l45.h
index 7a790d2ac..8944e43ec 100644
--- a/sound/soc/codecs/cs35l45.h
+++ b/sound/soc/codecs/cs35l45.h
@@ -144,6 +144,7 @@
 #define CS35L45_DSP1_SCRATCH2			0x02B805C8
 #define CS35L45_DSP1_SCRATCH3			0x02B805D0
 #define CS35L45_DSP1_SCRATCH4			0x02B805D8
+#define CS35L45_DSP1_CORE_SOFT_RESET		0x02B80010
 #define CS35L45_DSP1_CCM_CORE_CONTROL		0x02BC1000
 #define CS35L45_DSP1_YMEM_PACK_0		0x02C00000
 #define CS35L45_DSP1_YMEM_PACK_1532		0x02C017F0
@@ -181,6 +182,7 @@
 
 /* BLOCK_ENABLES2 */
 #define CS35L45_ASP_EN_SHIFT			27
+#define CS35L45_SYNC_EN_SHIFT			8
 #define CS35L45_AMP_DRE_EN_SHIFT		20
 #define CS35L45_AMP_DRE_EN_MASK		BIT(20)
 #define CS35L45_MEM_RDY_SHIFT			1
@@ -501,6 +503,7 @@ struct cs35l45_private {
 	unsigned int i2c_addr;
 	enum control_bus_type bus_type;
 	struct regmap_irq_chip_data *irq_data;
+	bool allow_hibernate;
 };
 
 extern const struct dev_pm_ops cs35l45_pm_ops;
-- 
2.43.0

