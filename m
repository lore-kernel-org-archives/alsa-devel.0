Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79992606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ObyFnF/u;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AeSzCaCc
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id CF3F560237;
	Wed, 30 Dec 2026 17:42:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz CF3F560237
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648948;
	bh=uGd5BpuPSTjHepFoTt5jhRAAS0+q4ZHc0tGb8kiNR0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ObyFnF/uc7T+D0rZgKf+rfxDXGFEfrN3pidIV6dHSuEp5p58so/rL1MODtPJI/hNi
	 kG6zi/d9irLdymogxRpnlkh3i78QpPPBVbjRInLyFUH5YflZ+5B/Lpq4W7Pma7HV8N
	 DqNKJnQWY0T1oNNjRjG3w5ufkrYUO0D8Hj/RDjAE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CB656F89945; Wed, 30 Dec 2026 17:33:23 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 39D76F8993C;
	Wed, 30 Dec 2026 17:33:23 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D8FD7F80571; Wed, 30 Dec 2026 10:11:31 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798621891;
	b=AeotDEi8sriBfRiVLJlTuM62pf4AJA22KkdLXF4A+/V8U+O+T0RulYHuhOggKJvN+/Mr
	 r6Ef1Z4ua6xaLsmti6J8nlO5uRkKpb3JUPKo8NHZWVfeMGYGeo1dm3vQ5K3VnvmnM554u
	 ez/MVKhgCB2aq1Z1oVjzTxsPvp2WpWU1udtZR4ASUw+iWp6jaX08RDczWnwa9Va4YWtCz
	 uJyJQYu6diLHY5WCsujk5FgnrRKrNHUEA7AKHtiMmFGHG/iIdBjB907gdC8b205i6+98N
	 UcMiOAgOSMVpzOQTIwlaPeNqoabXKQifRPL7eOxtkRY2ILVb7hAG7h7xfYA0msaC21Q==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798621891;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=uGd5BpuPSTjHepFoTt5jhRAAS0+q4ZHc0tGb8kiNR0M=;
	b=fKOR7sH2T76/8GDeSafZA7iirgup57CNYC++ZpHa6c35/S9q1uYyEb9pmH1FCHo8uL3a
	 ITaxcY5PQD/QNrDdiNZP9ZOVItVFP7IY4I2ivKPJ4mneUk3/4ENTTbM0x0MtD4A3Ge9Tw
	 tn0GLAjvkzTjeW/DBi9jajOekFUfhVaaKbn69+xNyKzUZhiJi5cJ23L8NJbZDdMCnhu+N
	 gONK8mkYFlKzxy7uzeLhscOuU1xbJJUToHes4rX09tgc0s5feTk3W0qvXk7Ciwz9SuV74
	 DMEFhd9/2nK9jx7Z0LBRNgyhCb2reOw6adVEi60QdlOYy8JgJq/7XJ4WIpioBsWo2fw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=AeSzCaCc;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 57B64F80510
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 10:11:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 57B64F80510
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=AeSzCaCc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=LebSF/MjJmm0KJilqvs8QsvFIJfPuLd6n7NmafdGtP8=;
	b=AeSzCaCcZQHnz3KAOrbJwfkX1MsmzlpJHtP8FHxeR3haO/O9aaQF4CEFrVq/Vv
	OWbJarnbTsd5X02Tp5oBkvdZQQ0D1gA7UulrIm5fOxfM/ZICYtf1Mvod/I8Zy3ym
	A9Zb3xV6yXEdIFDhra/fEEqO87XcIY7j3CbX49BAfsXKs=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id
 _____wD3fx27yjRrNiuFSg--.50623S3;
	Wed, 30 Dec 2026 17:11:25 +0800 (CST)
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
 [PATCH v4 1/1] ASoC: cs35l45: fix DSP boot sequence after firmware download
Date: Wed, 30 Dec 2026 17:11:24 +0800
Message-ID: <179862188434.18100.6672584968352823226@163.com>
In-Reply-To: <179862188331.18100.14129856246413087224@163.com>
References: <179862188331.18100.14129856246413087224@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3fx27yjRrNiuFSg--.50623S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrykGr45GrWrZw13tF1UWrg_yoWrtFWfpF
	sxZayDKrn3Xw13AF1rtr4kW3WSvryIvF4rGr12yw1kJrnrtr18JF10yF1UKFn7WrW0kFya
	9F47W3yfGryYqrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jS6wZUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7B3JzWs0yr2ByQAA3V
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: Q7Z6RCY7IMIROHSH7P4HW2QG3IXI5OS6
X-Message-ID-Hash: Q7Z6RCY7IMIROHSH7P4HW2QG3IXI5OS6
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:17 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/Q7Z6RCY7IMIROHSH7P4HW2QG3IXI5OS6/>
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

Move the boot sequence into a wm_adsp pre_run callback. wm_adsp_run()
already flushes the download work, and cs_dsp_run() only calls pre_run
when cs_dsp.booted is set, under pwr_lock. The callback sets MEM_RDY,
asserts CORE_SOFT_RESET and sets PM_REMAP in CCM_CORE_CONTROL, returning
any regmap error before cs_dsp starts the core. The vendor driver uses
this sequence for the same firmware.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support: both CS35L45 amplifiers load
their protection firmware and playback works. Only the Y700 was tested;
other CS35L45 boards were not available for regression testing.

Fixes: 74b14e2850a3 ("ASoC: cs35l45: DSP Support")
Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 sound/soc/codecs/cs35l45-tables.c |  2 ++
 sound/soc/codecs/cs35l45.c        | 23 ++++++++++++++++++++---
 sound/soc/codecs/cs35l45.h        |  1 +
 3 files changed, 23 insertions(+), 3 deletions(-)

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
index 95763e1..3bec69a 100644
--- a/sound/soc/codecs/cs35l45.c
+++ b/sound/soc/codecs/cs35l45.c
@@ -113,6 +113,25 @@ static int cs35l45_global_en_ev(struct snd_soc_dapm_widg=
et *w,
 	return 0;
 }
=20
+static int cs35l45_dsp_pre_run(struct wm_adsp *dsp)
+{
+	struct cs35l45_private *cs35l45 =3D
+		container_of(dsp, struct cs35l45_private, dsp);
+	int ret;
+
+	ret =3D regmap_set_bits(cs35l45->regmap, CS35L45_PWRMGT_CTL,
+			      CS35L45_MEM_RDY_MASK);
+	if (ret)
+		return ret;
+
+	ret =3D regmap_write(cs35l45->regmap, CS35L45_DSP1_CORE_SOFT_RESET, 1);
+	if (ret)
+		return ret;
+
+	return regmap_write(cs35l45->regmap, CS35L45_DSP1_CCM_CORE_CONTROL,
+			    CS35L45_CCM_PM_REMAP_MASK);
+}
+
 static int cs35l45_dsp_preload_ev(struct snd_soc_dapm_widget *w,
 				  struct snd_kcontrol *kcontrol, int event)
 {
@@ -130,9 +149,6 @@ static int cs35l45_dsp_preload_ev(struct snd_soc_dapm_wid=
get *w,
 		if (cs35l45->dsp.cs_dsp.running)
 			return 0;
=20
-		regmap_set_bits(cs35l45->regmap, CS35L45_PWRMGT_CTL,
-				   CS35L45_MEM_RDY_MASK);
-
 		return wm_adsp_event(w, kcontrol, event);
 	case SND_SOC_DAPM_PRE_PMD:
 		if (cs35l45->dsp.preloaded)
@@ -2237,6 +2253,7 @@ static int cs35l45_dsp_init(struct cs35l45_private *cs3=
5l45)
 	dsp->cs_dsp.mem =3D cs35l45_dsp1_regions;
 	dsp->cs_dsp.num_mems =3D ARRAY_SIZE(cs35l45_dsp1_regions);
 	dsp->cs_dsp.lock_regions =3D 0xFFFFFFFF;
+	dsp->pre_run =3D cs35l45_dsp_pre_run;
=20
 	ret =3D wm_halo_init(dsp);
=20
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
2.43.0

