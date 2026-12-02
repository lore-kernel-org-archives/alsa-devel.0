Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E20606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=V2f7qBsS;
	dkim=pass (1024-bit key) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=EGIY/rIo
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 15003607DA;
	Wed,  2 Dec 2026 12:05:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 15003607DA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209522;
	bh=NxBoWkpdhBTcTc8PPmEZxaZZ2Kow5q3upueRkKDoD9U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=V2f7qBsSKTX36BR4GZcq6F6IGobcMYkA9IWXcr00A8jOtvi8eB2KGROnYMwyCcf1o
	 yTTwJkNUkGs2GcVJIt7hVZWpe5FNINvCxiODYFegXUbhY7Bb7WlTjCyYCJAl0aGiB7
	 CRxm8sZm1kDZP9MBkFOhjaW0GztPEHjheOIcGWGY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F2D25F89FAD; Wed,  2 Dec 2026 11:42:15 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id EDAB9F80846;
	Wed,  2 Dec 2026 11:42:14 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EDC96F8051D; Wed,  2 Dec 2026 03:22:25 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=160.236.53.18
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796178142;
	b=jRui4/pQZSjySWet6oT/Yt61AEI64V9mmtJ1rhD0mnJry0JewVTryg8XU73Fpa+acvIG
	 ilGUUmd7nfpB6kWnKA2l+zsN1hpOAB05EU6cqGlHXlkiWkVXFENpPSLoQO9IZrw08G45a
	 +IgmVD/mFVMhmOIXiWCB2xGuRhlall5QqIHhnXehaO/CXsPC2QP1K4wwKF1Mzd+2dCnck
	 Klblgnm7dYDw4y6FhyCAagEXkFLOFKWo1M5Z0Zv1zlJoF0y9cSO7SsSb28Og5W4FL9b8m
	 kpWGuR/qsZW7Jjap+FrzhA+MZn6niMyvw4+VIZ0fLDAUTHtHgxkSVNR87yq/BdQLzrQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796178142;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature;
	bh=NxBoWkpdhBTcTc8PPmEZxaZZ2Kow5q3upueRkKDoD9U=;
	b=a863IiSj8LMuHOB9pRhvo/wt84CAZ2cIcQ3i+4surVk2csMK9OwPtHPsCJ3M4Gq9DLhw
	 froS/nj4QcLhb/cLIWOHQ1ennBvSmFPKv1MHJeSxxOOARrBwPbbwpZuOr9/l+ZDKqQifL
	 9gVqLvgqWlYGDOdwMXXnzt4pIlSDyhYjQWMLgT5blrTlvBWjWLXi8iXdpH34icncPj1jd
	 oOe8YgJ3X9WXUS0Cf0FZTAmFt2m7iXhSW1dqNl362Dfg6jBwGOElc/g4E51dM3rCa/nZV
	 SX76Dc2ZHLL/yTQ3/o7scsOmnL7k22hn4mw79TcR/MQQDu5MZoH0+1X+6uTSm8a4s6g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b="EGIY/rIo";
	arc=none smtp.remote-ip=160.236.53.18
Received: from mail-m1602365318.xmail.ntesmail.com
 (mail-m1602365318.xmail.ntesmail.com [160.236.53.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 6756EF8012A
	for <alsa-devel@alsa-project.org>; Wed,  2 Dec 2026 03:22:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6756EF8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=EGIY/rIo
Received: from Wangqianghua.localdomain (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56c097dbb;
	Wed, 2 Dec 2026 10:22:13 +0800 (GMT+08:00)
From: Qianghua Wang <qianghua.wang@senarytech.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	bo liu <bo.liu@senarytech.com>,
	Qianghua Wang <qianghua.wang@senarytech.com>
Subject: [PATCH v3 2/3] ASoC: sdw_utils: add SN622x codec_info and DAPM hooks
Date: Wed,  2 Dec 2026 10:22:08 +0800
Message-ID: <20261202022209.77448-3-qianghua.wang@senarytech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202022209.77448-1-qianghua.wang@senarytech.com>
References: <20261202022209.77448-1-qianghua.wang@senarytech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2348f430109d8kunmf567d604db0476
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHxlIVklMGUxCQhhOSktJH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVKS0
	hKT0hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=EGIY/rIov55sTZ+4gVlz92XguOZUCDZEr1A3kkv83Z2teWQsCtYSQ9E3N6wyQbdrWH1iFZUtMrZhiGX+CIe0gdidivYGbQP29vXQvUNDcbXSgIoUYJzWuflEEf3XvFRDFm/Q1g2KhwJMKno2h/ssHnfJp/XEP1fSCXSYxhvhZNY=;
 c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=q310IukHi1B4OCs3lS4zQQGmLjBVutqtI5EEDAq3lfM=;
	h=date:mime-version:subject:message-id:from;
X-MailFrom: qianghua.wang@senarytech.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: PR7HHPCZWSHLIVDGMD3DAHVHKOHC6CUC
X-Message-ID-Hash: PR7HHPCZWSHLIVDGMD3DAHVHKOHC6CUC
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:25 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/PR7HHPCZWSHLIVDGMD3DAHVHKOHC6CUC/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Register SN6220/SN6224 part_id entries (0x184c/0x6220 and 0x1850/0x6224) in
codec_info_list, add sn622x speaker DAPM routes, and use dynamic name_prefix
for Senary DMIC card routing (senary_dmic widgets/controls shared with SN624x).

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>
---
 sound/soc/sdw_utils/soc_sdw_senary_amp.c  |   2 +
 sound/soc/sdw_utils/soc_sdw_senary_dmic.c |  28 +--
 sound/soc/sdw_utils/soc_sdw_senary_sdca.c |   9 +-
 sound/soc/sdw_utils/soc_sdw_utils.c       | 201 ++++++++++++++++++++--
 4 files changed, 209 insertions(+), 31 deletions(-)

diff --git a/sound/soc/sdw_utils/soc_sdw_senary_amp.c b/sound/soc/sdw_utils/soc_sdw_senary_amp.c
index 9370402ab..3cfc41b7a 100644
--- a/sound/soc/sdw_utils/soc_sdw_senary_amp.c
+++ b/sound/soc/sdw_utils/soc_sdw_senary_amp.c
@@ -25,11 +25,13 @@ int asoc_sdw_senary_amp_exit(struct snd_soc_card *card, struct snd_soc_dai_link
 	if (ctx->amp_dev1) {
 		device_remove_software_node(ctx->amp_dev1);
 		put_device(ctx->amp_dev1);
+		ctx->amp_dev1 = NULL;
 	}
 
 	if (ctx->amp_dev2) {
 		device_remove_software_node(ctx->amp_dev2);
 		put_device(ctx->amp_dev2);
+		ctx->amp_dev2 = NULL;
 	}
 
 	return 0;
diff --git a/sound/soc/sdw_utils/soc_sdw_senary_dmic.c b/sound/soc/sdw_utils/soc_sdw_senary_dmic.c
index 725f4658e..82e9a8b34 100644
--- a/sound/soc/sdw_utils/soc_sdw_senary_dmic.c
+++ b/sound/soc/sdw_utils/soc_sdw_senary_dmic.c
@@ -10,11 +10,6 @@
 #include <sound/soc-dapm.h>
 #include <sound/soc_sdw_utils.h>
 
-/* Card pin "Dmic" → codec input (name_prefix + " DMIC") */
-static const struct snd_soc_dapm_route senary_dmic_map[] = {
-	{ "sn624x DMIC", NULL, "Dmic" },
-};
-
 static const struct snd_soc_dapm_route senary_dmic_map_bare[] = {
 	{ "DMIC", NULL, "Dmic" },
 };
@@ -24,21 +19,34 @@ int asoc_sdw_senary_dmic_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_so
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
 	struct snd_soc_component *component;
+	struct snd_soc_dapm_route route;
+	char *codec_dmic;
 	char *mic_name;
 	int ret;
 
 	component = dai->component;
 
 	if (component->name_prefix) {
-		ret = snd_soc_dapm_add_routes(dapm, senary_dmic_map,
-					      ARRAY_SIZE(senary_dmic_map));
+		codec_dmic = devm_kasprintf(card->dev, GFP_KERNEL, "%s DMIC",
+					    component->name_prefix);
+		if (!codec_dmic)
+			return -ENOMEM;
+		route = (struct snd_soc_dapm_route){ codec_dmic, NULL, "Dmic" };
+		ret = snd_soc_dapm_add_routes(dapm, &route, 1);
 		mic_name = devm_kstrdup(card->dev, component->name_prefix, GFP_KERNEL);
 	} else {
-		dev_warn(card->dev, "sn624x dmic: component %s has no name_prefix\n",
+		const char *name = component->name;
+
+		dev_warn(card->dev, "senary dmic: component %s has no name_prefix\n",
 			 component->name);
 		ret = snd_soc_dapm_add_routes(dapm, senary_dmic_map_bare,
 					      ARRAY_SIZE(senary_dmic_map_bare));
-		mic_name = devm_kstrdup(card->dev, "sn624x", GFP_KERNEL);
+		if (name && name[0])
+			mic_name = devm_kstrdup(card->dev, name, GFP_KERNEL);
+		else if (dai->name)
+			mic_name = devm_kstrdup(card->dev, dai->name, GFP_KERNEL);
+		else
+			mic_name = NULL;
 	}
 	if (ret) {
 		dev_err(card->dev, "senary dmic map addition failed: %d\n", ret);
@@ -57,4 +65,4 @@ int asoc_sdw_senary_dmic_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_so
 
 	return 0;
 }
-EXPORT_SYMBOL_NS(asoc_sdw_senary_dmic_rtd_init, "SND_SOC_SDW_UTILS");
+EXPORT_SYMBOL_NS(asoc_sdw_senary_dmic_rtd_init, "SND_SOC_SDW_UTILS");
\ No newline at end of file
diff --git a/sound/soc/sdw_utils/soc_sdw_senary_sdca.c b/sound/soc/sdw_utils/soc_sdw_senary_sdca.c
index 0adde845a..9c51d8588 100644
--- a/sound/soc/sdw_utils/soc_sdw_senary_sdca.c
+++ b/sound/soc/sdw_utils/soc_sdw_senary_sdca.c
@@ -22,6 +22,10 @@ static const struct snd_soc_dapm_route sn624x_spk_map_bare[] = {
 	{ "Speaker", NULL, "SPK" },
 };
 
+static const struct snd_soc_dapm_route sn622x_spk_map[] = {
+	{ "Speaker", NULL, "sn622x SPK" },
+};
+
 /* Structure to map codec names to respective route arrays and sizes */
 struct codec_route_map {
 	const char *codec_name;
@@ -31,6 +35,7 @@ struct codec_route_map {
 
 /* Codec route maps array */
 static const struct codec_route_map codec_routes[] = {
+	{ "sn622x", sn622x_spk_map, ARRAY_SIZE(sn622x_spk_map) },
 	{ "sn624x", sn624x_spk_map, ARRAY_SIZE(sn624x_spk_map) },
 };
 
@@ -60,10 +65,10 @@ int asoc_sdw_senary_sdca_spk_rtd_init(struct snd_soc_pcm_runtime *rtd, struct sn
 
 	/*
 	 * No name_prefix means the codec widgets were created as "SPK",
-	 * not "sn624x SPK". DAI name is still sn624x-sdca-aif2.
+	 * not "<prefix> SPK" (e.g. sn624x SPK / sn622x SPK).
 	 */
 	if (!dai->component->name_prefix) {
-		dev_warn(rtd->dev, "sn624x spk: component %s has no name_prefix\n",
+		dev_warn(rtd->dev, "senary spk: component %s has no name_prefix\n",
 			 dai->component->name);
 		routes = sn624x_spk_map_bare;
 		nroutes = ARRAY_SIZE(sn624x_spk_map_bare);
diff --git a/sound/soc/sdw_utils/soc_sdw_utils.c b/sound/soc/sdw_utils/soc_sdw_utils.c
index fefc4d7f5..f7d801d5b 100644
--- a/sound/soc/sdw_utils/soc_sdw_utils.c
+++ b/sound/soc/sdw_utils/soc_sdw_utils.c
@@ -17,12 +17,12 @@ static const struct snd_soc_dapm_widget generic_dmic_widgets[] = {
 	SND_SOC_DAPM_MIC("DMIC", NULL),
 };
 
-/* Senary SN624x UCM uses CaptureMixerElem "Dmic"; keep separate from generic DMIC. */
-static const struct snd_soc_dapm_widget sn624x_dmic_widgets[] = {
+/* Senary SN622x/SN624x: UCM "Dmic" + Dmic Switch (not generic "DMIC"). */
+static const struct snd_soc_dapm_widget senary_dmic_widgets[] = {
 	SND_SOC_DAPM_MIC("Dmic", NULL),
 };
 
-static const struct snd_kcontrol_new sn624x_dmic_controls[] = {
+static const struct snd_kcontrol_new senary_dmic_controls[] = {
 	SOC_DAPM_PIN_SWITCH("Dmic"),
 };
 
@@ -1537,10 +1537,10 @@ struct asoc_sdw_codec_info codec_info_list[] = {
 				.dai_type = SOC_SDW_DAI_TYPE_MIC,
 				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
 				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
-				.widgets = sn624x_dmic_widgets,
-				.num_widgets = ARRAY_SIZE(sn624x_dmic_widgets),
-				.controls = sn624x_dmic_controls,
-				.num_controls = ARRAY_SIZE(sn624x_dmic_controls),
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
 				.quirk = SOC_SDW_CODEC_MIC,
 				.quirk_exclude = true,
 			},
@@ -1588,10 +1588,10 @@ struct asoc_sdw_codec_info codec_info_list[] = {
 				.dai_type = SOC_SDW_DAI_TYPE_MIC,
 				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
 				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
-				.widgets = sn624x_dmic_widgets,
-				.num_widgets = ARRAY_SIZE(sn624x_dmic_widgets),
-				.controls = sn624x_dmic_controls,
-				.num_controls = ARRAY_SIZE(sn624x_dmic_controls),
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
 				.quirk = SOC_SDW_CODEC_MIC,
 				.quirk_exclude = true,
 			},
@@ -1639,10 +1639,10 @@ struct asoc_sdw_codec_info codec_info_list[] = {
 				.dai_type = SOC_SDW_DAI_TYPE_MIC,
 				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
 				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
-				.widgets = sn624x_dmic_widgets,
-				.num_widgets = ARRAY_SIZE(sn624x_dmic_widgets),
-				.controls = sn624x_dmic_controls,
-				.num_controls = ARRAY_SIZE(sn624x_dmic_controls),
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
 				.quirk = SOC_SDW_CODEC_MIC,
 				.quirk_exclude = true,
 			},
@@ -1690,16 +1690,179 @@ struct asoc_sdw_codec_info codec_info_list[] = {
 				.dai_type = SOC_SDW_DAI_TYPE_MIC,
 				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
 				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
-				.widgets = sn624x_dmic_widgets,
-				.num_widgets = ARRAY_SIZE(sn624x_dmic_widgets),
-				.controls = sn624x_dmic_controls,
-				.num_controls = ARRAY_SIZE(sn624x_dmic_controls),
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
 				.quirk = SOC_SDW_CODEC_MIC,
 				.quirk_exclude = true,
 			},
 		},
 		.dai_num = 3,
 	},
+	/*
+	 * Senary SN622x: speaker amp + DMIC only (no UAJ jack).
+	 * SN6220 and SN6224 share topology; only SoundWire part_id differs.
+	 *
+	 * Silicone/ACPI may report either encoding (both observed in the field):
+	 *   SN624x-style part digits: SN6220 -> 0x6220, SN6224 -> 0x6224
+	 *     (same rule as SN6244 part_id 0x6244 in the table above).
+	 *   Decimal-as-value: SN6220 -> 0x184c (6220), SN6224 -> 0x1850 (6224).
+	 * One row per (vendor_id, part_id) pair — asoc_sdw_find_codec_info_part()
+	 * matches exactly. Do not use 0x1864 (6244 decimal, SN624x).
+	 */
+	/* SN6220, part_id 0x184c */
+	{
+		.vendor_id = 0x0496,
+		.part_id = 0x184c,
+		.name_prefix = "sn622x",
+		.ignore_internal_dmic = true,
+		.dais = {
+			{
+				.direction = {true, false},
+				.dai_name = "sn622x-sdca-aif",
+				.component_name = "sn622x",
+				.dai_type = SOC_SDW_DAI_TYPE_AMP,
+				.dailink = {SOC_SDW_AMP_OUT_DAI_ID, SOC_SDW_UNUSED_DAI_ID},
+				.init = asoc_sdw_senary_amp_init,
+				.rtd_init = asoc_sdw_senary_sdca_spk_rtd_init,
+				.controls = generic_spk_controls,
+				.num_controls = ARRAY_SIZE(generic_spk_controls),
+				.widgets = generic_spk_widgets,
+				.num_widgets = ARRAY_SIZE(generic_spk_widgets),
+				.quirk = SOC_SDW_CODEC_SPKR,
+				.quirk_exclude = true,
+			},
+			{
+				.direction = {false, true},
+				.dai_name = "sn622x-sdca-aif2",
+				.dai_type = SOC_SDW_DAI_TYPE_MIC,
+				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
+				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
+				.quirk = SOC_SDW_CODEC_MIC,
+				.quirk_exclude = true,
+			},
+		},
+		.dai_num = 2,
+	},
+	/* SN6220, part_id 0x6220 */
+	{
+		.vendor_id = 0x0496,
+		.part_id = 0x6220,
+		.name_prefix = "sn622x",
+		.ignore_internal_dmic = true,
+		.dais = {
+			{
+				.direction = {true, false},
+				.dai_name = "sn622x-sdca-aif",
+				.component_name = "sn622x",
+				.dai_type = SOC_SDW_DAI_TYPE_AMP,
+				.dailink = {SOC_SDW_AMP_OUT_DAI_ID, SOC_SDW_UNUSED_DAI_ID},
+				.init = asoc_sdw_senary_amp_init,
+				.rtd_init = asoc_sdw_senary_sdca_spk_rtd_init,
+				.controls = generic_spk_controls,
+				.num_controls = ARRAY_SIZE(generic_spk_controls),
+				.widgets = generic_spk_widgets,
+				.num_widgets = ARRAY_SIZE(generic_spk_widgets),
+				.quirk = SOC_SDW_CODEC_SPKR,
+				.quirk_exclude = true,
+			},
+			{
+				.direction = {false, true},
+				.dai_name = "sn622x-sdca-aif2",
+				.dai_type = SOC_SDW_DAI_TYPE_MIC,
+				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
+				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
+				.quirk = SOC_SDW_CODEC_MIC,
+				.quirk_exclude = true,
+			},
+		},
+		.dai_num = 2,
+	},
+	/* SN6224, part_id 0x1850 */
+	{
+		.vendor_id = 0x0496,
+		.part_id = 0x1850,
+		.name_prefix = "sn622x",
+		.ignore_internal_dmic = true,
+		.dais = {
+			{
+				.direction = {true, false},
+				.dai_name = "sn622x-sdca-aif",
+				.component_name = "sn622x",
+				.dai_type = SOC_SDW_DAI_TYPE_AMP,
+				.dailink = {SOC_SDW_AMP_OUT_DAI_ID, SOC_SDW_UNUSED_DAI_ID},
+				.init = asoc_sdw_senary_amp_init,
+				.rtd_init = asoc_sdw_senary_sdca_spk_rtd_init,
+				.controls = generic_spk_controls,
+				.num_controls = ARRAY_SIZE(generic_spk_controls),
+				.widgets = generic_spk_widgets,
+				.num_widgets = ARRAY_SIZE(generic_spk_widgets),
+				.quirk = SOC_SDW_CODEC_SPKR,
+				.quirk_exclude = true,
+			},
+			{
+				.direction = {false, true},
+				.dai_name = "sn622x-sdca-aif2",
+				.dai_type = SOC_SDW_DAI_TYPE_MIC,
+				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
+				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
+				.quirk = SOC_SDW_CODEC_MIC,
+				.quirk_exclude = true,
+			},
+		},
+		.dai_num = 2,
+	},
+	/* SN6224, part_id 0x6224 */
+	{
+		.vendor_id = 0x0496,
+		.part_id = 0x6224,
+		.name_prefix = "sn622x",
+		.ignore_internal_dmic = true,
+		.dais = {
+			{
+				.direction = {true, false},
+				.dai_name = "sn622x-sdca-aif",
+				.component_name = "sn622x",
+				.dai_type = SOC_SDW_DAI_TYPE_AMP,
+				.dailink = {SOC_SDW_AMP_OUT_DAI_ID, SOC_SDW_UNUSED_DAI_ID},
+				.init = asoc_sdw_senary_amp_init,
+				.rtd_init = asoc_sdw_senary_sdca_spk_rtd_init,
+				.controls = generic_spk_controls,
+				.num_controls = ARRAY_SIZE(generic_spk_controls),
+				.widgets = generic_spk_widgets,
+				.num_widgets = ARRAY_SIZE(generic_spk_widgets),
+				.quirk = SOC_SDW_CODEC_SPKR,
+				.quirk_exclude = true,
+			},
+			{
+				.direction = {false, true},
+				.dai_name = "sn622x-sdca-aif2",
+				.dai_type = SOC_SDW_DAI_TYPE_MIC,
+				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
+				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
+				.quirk = SOC_SDW_CODEC_MIC,
+				.quirk_exclude = true,
+			},
+		},
+		.dai_num = 2,
+	},
 };
 EXPORT_SYMBOL_NS(codec_info_list, "SND_SOC_SDW_UTILS");
 
-- 
2.43.0

