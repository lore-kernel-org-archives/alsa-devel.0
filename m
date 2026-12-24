Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89E8606A31A
	for <alsa-devel@archiver.kernel.org>; Thu, 24 Dec 2026 05:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=bl1FVarH;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=dzi+rkjX
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6F239601FD;
	Thu, 24 Dec 2026 06:34:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6F239601FD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798090478;
	bh=C+rxHI1dVOfRjq3xyvc0Ktsj17wPTBGE2pYSBnQ4Tr8=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=bl1FVarHXdvSZJtfrFYXvNA4kDjQcZ86WVuhFJSiw9lb5VnMergz/dY+eVnrCxWxx
	 LfR8/aolFYraTvPfrZLZ6cuJ/KmUHmE4TTbx2KDGl6VO5MfVQO5LO/BgfypFaEfXnP
	 ipITLm6o8SwviTim6clbBCpqElOGe9S3lkMSok6g=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1709CF805FF; Thu, 24 Dec 2026 06:34:03 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C955BF805FF;
	Thu, 24 Dec 2026 06:34:03 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D192CF8055B; Thu, 24 Dec 2026 06:33:57 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798090433;
	b=Y21kje8aqVQdiPQnEOath7NDhW72KOatpFhLpDVieEn2kNwwnmo2/m7bGBn65oZ4aQZh
	 tqaWX8aow4HRUv24TrdokqzRJZRkimxJ5E1GFvEkVwT96OO6YaYaR6uJBAl17gLjY3rj5
	 3CCGeVdTObE4qSmnslRmeUt6z+o6obEOuahAuBiRc3ko3EzhtFxkaY+2o5SA3vHOS9Bfc
	 9DeZ1Jclb0ZVx8qntt5Le9kPlSyt7zQXV+a/E+puKtfRKvBnsg+uG/pHGrGstdWC7H18d
	 YJOt6dhy8QZh4HkjyNRNglno2uJuzvsa0xQPuUcEtTbfamc+Hr9aO+RX7o5gaucp0NA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798090433;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=C+rxHI1dVOfRjq3xyvc0Ktsj17wPTBGE2pYSBnQ4Tr8=;
	b=IIYlAjs20GiUCm/9Y4zO7Zg0Kco4pjDgeKiLQt76zKE5YHxxfKW0kbPMghINGgWeD89Z
	 bhFH0vmmpQmtQbNrgBAhPbpEUZexoL3uNsyS/vM8qkIMDNabb0wEncXGUe7ts7Pr8u2Ka
	 /+TYb+hudvp8CUIthcGvyTUokfp7wX4F4BsR0M9gLQ1vAETxAtZt5o0qgyfdj/gvYpSL5
	 6kQm9u+K2NOF4VYilibhXGlcaee4FGcFgPyCDBPUuodmgrYAON1a4NtBtviZb7ZfErziu
	 LVq9JDm0Xzm2iZsIVTAO5XqvR66a+SMS+aBONr3ZMf5JGtstuKGE15hhcFFkQxXl5Tg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=dzi+rkjX;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D1239F800D2
	for <alsa-devel@alsa-project.org>; Thu, 24 Dec 2026 06:33:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D1239F800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=dzi+rkjX
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BO5XgCkA3114834,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798090422; bh=JxIngYcS4bldVRV/hdU+QdZMVqbSPL2ZrwblUi33zTo=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=dzi+rkjXKyBzje+luSbr2Iikhgpo6R/GAsKvctn1G3CiGZAvWpKE3b2HT+3rlY2b8
	 tYgI1TzPQLqw7LweDRL3bY+iRetINXrPgdj1o7JhZQEc3zslFiTzG+eBHqdEdzdIzT
	 FCp7q1rd9HdbxIix2WDo3PouwxxicIySrr9tNL9d1MzrliuCXcgD0Ew9u/bNc+gOfp
	 VBQueu2uepFlGvDKV9oG4j750RnGbHr9ADc+S3FjLM0ISGysv2OWzsreiUECv9mey1
	 QkEU61dSi1/gkHko9kZmUTKlMJ7+Y7NOhxYl2DYSIZKbjd+hqgq5p6JpHCihZU+Jyg
	 AOqUC4C0uIyog==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BO5XgCkA3114834
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 24 Dec 2026 13:33:42 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 13:33:42 +0800
Received: from RTKEXHMBS04.realtek.com.tw (10.21.1.54) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 13:33:41 +0800
Received: from sw-server.localdomain (172.24.54.4) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 13:33:41 +0800
From: <jack.yu@realtek.com>
To: <broonie@kernel.org>, <lgirdwood@gmail.com>
CC: <alsa-devel@alsa-project.org>, <lars@metafoo.de>, <flove@realtek.com>,
	<oder_chiou@realtek.com>, <shumingf@realtek.com>, <derek.fang@realtek.com>,
	Jack Yu <jack.yu@realtek.com>
Subject: [PATCH] ASoC: rt722-sdca: add speaker quirk for Acer SFP14-55 and
 SFN14-55
Date: Thu, 24 Dec 2026 13:33:39 +0800
Message-ID: <20261224053339.1655770-1-jack.yu@realtek.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
Message-ID-Hash: OJUFPNWL3MXSTEIRWSV2EURRUDNJGTMP
X-Message-ID-Hash: OJUFPNWL3MXSTEIRWSV2EURRUDNJGTMP
X-MailFrom: jack.yu@realtek.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/OJUFPNWL3MXSTEIRWSV2EURRUDNJGTMP/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jack Yu <jack.yu@realtek.com>

The internal speakers of the Acer Swift Pro SFP14-55 and Swift Neo
SFN14-55 stay silent because the BIOS (DisCo AF04) puts the amp power
domain at entity 0x41, while the generic preset maps it to 0x23, so the
amp is never powered; EAPD is also register controlled on these machines.

Add a DMI quirk that sends the amp PDE requests to entity 0x41, applies
the AF04 settings, and raises EAPD with an 80 ms settling time after PS0
(lowering it before PS3). The AF04 table is identical on both machines.
Other platforms are unchanged.

Link: https://github.com/thesofproject/linux/issues/6040
Link: https://github.com/thesofproject/sof/issues/11708

Signed-off-by: Jack Yu <jack.yu@realtek.com>
---
 sound/soc/codecs/rt722-sdca-sdw.c |   6 ++
 sound/soc/codecs/rt722-sdca-sdw.h |   2 +
 sound/soc/codecs/rt722-sdca.c     | 104 ++++++++++++++++++++++++++++--
 sound/soc/codecs/rt722-sdca.h     |   8 +++
 4 files changed, 113 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/rt722-sdca-sdw.c b/sound/soc/codecs/rt722-sdca-sdw.c
index 5c17426bc2fc..5218025fb6ea 100644
--- a/sound/soc/codecs/rt722-sdca-sdw.c
+++ b/sound/soc/codecs/rt722-sdca-sdw.c
@@ -82,6 +82,10 @@ static int rt722_sdca_mbq_size(struct device *dev, unsigned int reg)
 			  RT722_SDCA_CTL_REQ_POWER_STATE, 0):
 	case SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT_PDE23,
 			  RT722_SDCA_CTL_ACTUAL_POWER_STATE, 0):
+	case SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT_PDE41,
+			  RT722_SDCA_CTL_REQ_POWER_STATE, 0):
+	case SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT_PDE41,
+			  RT722_SDCA_CTL_ACTUAL_POWER_STATE, 0):
 	case SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT0, RT722_SDCA_CTL_FUNC_STATUS, 0):
 	case SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT_CS31,
 			  RT722_SDCA_CTL_SAMPLE_FREQ_INDEX, 0):
@@ -125,6 +129,7 @@ static int rt722_sdca_mbq_size(struct device *dev, unsigned int reg)
 	case 0x5b00003:
 	case 0x5c00011:
 	case 0x5d00006:
+	case 0x5d10000 ... 0x5d10004:
 	case 0x5f00000 ... 0x5f0000d:
 	case 0x5f00030:
 	case 0x6100000 ... 0x6100051:
@@ -193,6 +198,7 @@ static bool rt722_sdca_volatile_register(struct device *dev, unsigned int reg)
 			RT722_SDCA_CTL_HIDTX_MESSAGE_LENGTH, 0):
 	case SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT0, RT722_SDCA_CTL_FUNC_STATUS, 0):
 	case SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT_PDE23, RT722_SDCA_CTL_ACTUAL_POWER_STATE, 0):
+	case SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT_PDE41, RT722_SDCA_CTL_ACTUAL_POWER_STATE, 0):
 	case RT722_BUF_ADDR_HID1 ... RT722_BUF_ADDR_HID2:
 	case 0x2000000:
 	case 0x2000007:
diff --git a/sound/soc/codecs/rt722-sdca-sdw.h b/sound/soc/codecs/rt722-sdca-sdw.h
index c5dd472a2c00..bd6ad38cb3cb 100644
--- a/sound/soc/codecs/rt722-sdca-sdw.h
+++ b/sound/soc/codecs/rt722-sdca-sdw.h
@@ -114,6 +114,8 @@ static const struct reg_default rt722_sdca_reg_defaults[] = {
 		0x0000 },
 	{ SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT_PDE23, RT722_SDCA_CTL_REQ_POWER_STATE, 0),
 		0x03 },
+	{ SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT_PDE41, RT722_SDCA_CTL_REQ_POWER_STATE, 0),
+		0x03 },
 	{ SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT_CS31, RT722_SDCA_CTL_SAMPLE_FREQ_INDEX, 0),
 		0x09 },
 	{ SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT_OT23, RT722_SDCA_CTL_VENDOR_DEF, 0), 0x00 },
diff --git a/sound/soc/codecs/rt722-sdca.c b/sound/soc/codecs/rt722-sdca.c
index 7f087bff48ef..40942779aadc 100644
--- a/sound/soc/codecs/rt722-sdca.c
+++ b/sound/soc/codecs/rt722-sdca.c
@@ -77,6 +77,70 @@ static int rt722_sdca_index_update_bits(struct rt722_sdca_priv *rt722,
 	return rt722_sdca_index_write(rt722, nid, reg, tmp);
 }
 
+#define RT722_QUIRK_ACER_SFP14_55	BIT(0)
+
+static const struct dmi_system_id rt722_sdca_quirk_table[] = {
+	{
+		.ident = "Acer Swift Pro SFP14-55",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "SFP14-55"),
+			DMI_MATCH(DMI_BOARD_NAME, "SFP14-55"),
+		},
+		.driver_data = (void *)RT722_QUIRK_ACER_SFP14_55,
+	},
+	{
+		/* Same amp settings (AF04) as the SFP14-55 */
+		.ident = "Acer Swift Neo SFN14-55",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "SFN14-55"),
+			DMI_MATCH(DMI_BOARD_NAME, "SFN14-55"),
+		},
+		.driver_data = (void *)RT722_QUIRK_ACER_SFP14_55,
+	},
+	{}
+};
+
+static void rt722_sdca_acer_sfp14_55_preset(struct rt722_sdca_priv *rt722)
+{
+	/* Amp power domain at entity 0x41 */
+	rt722_sdca_index_write(rt722, RT722_VENDOR_HDA_CTL,
+			       RT722_AMP_PDE_FLOAT_CTL, 0x4141);
+
+	/* Class-D settings */
+	rt722_sdca_index_write(rt722, RT722_VENDOR_REG, RT722_CLSD_CTRL2, 0x890a);
+	rt722_sdca_index_write(rt722, RT722_VENDOR_REG, 0x37, 0xfc15);
+	regmap_write(rt722->regmap, 0x2f03, 0x06);
+
+	/* NID 0x5d block */
+	rt722_sdca_index_write(rt722, 0x5d, 0x10000, 0x99ff);
+	rt722_sdca_index_write(rt722, 0x5d, 0x10002, 0x0000);
+	rt722_sdca_index_write(rt722, 0x5d, 0x10003, 0x0025);
+	rt722_sdca_index_write(rt722, 0x5d, 0x10004, 0x5f5f);
+
+	/* Line3 from Front DAC, power and mute following the amp function */
+	rt722_sdca_index_write(rt722, RT722_VENDOR_HDA_CTL, 0x01, 0x0100);
+	rt722_sdca_index_write(rt722, RT722_VENDOR_HDA_CTL, 0x3d, 0x1041);
+	rt722_sdca_index_write(rt722, RT722_VENDOR_HDA_CTL, 0x20, 0x413e);
+	rt722_sdca_index_write(rt722, RT722_VENDOR_HDA_CTL, 0x39, 0x1041);
+	rt722_sdca_index_write(rt722, RT722_VENDOR_HDA_CTL, 0x1b, 0x0600);
+
+	/* Pin 11 as EAPD, EAPD controlled by register and low until playback */
+	rt722_sdca_index_write(rt722, RT722_VENDOR_REG, 0x40, 0x8800);
+	rt722_sdca_index_update_bits(rt722, RT722_VENDOR_REG, RT722_AMP_EAPD_CTL,
+				     RT722_EAPD_SEL_REG | RT722_EAPD_OUT_HIGH,
+				     RT722_EAPD_SEL_REG);
+}
+
+static void rt722_sdca_acer_sfp14_55_eapd(struct rt722_sdca_priv *rt722, bool on)
+{
+	rt722_sdca_index_update_bits(rt722, RT722_VENDOR_REG, RT722_AMP_EAPD_CTL,
+				     RT722_EAPD_SEL_REG | RT722_EAPD_OUT_HIGH,
+				     RT722_EAPD_SEL_REG |
+				     (on ? RT722_EAPD_OUT_HIGH : 0));
+}
+
 static int rt722_sdca_btn_type(unsigned char *buffer)
 {
 	if ((*buffer & 0xf0) == 0x10 || (*buffer & 0x0f) == 0x01 || (*(buffer + 1) == 0x01) ||
@@ -1262,20 +1326,29 @@ static int rt722_sdca_pde23_event(struct snd_soc_dapm_widget *w,
 	struct snd_soc_component *component =
 		snd_soc_dapm_to_component(w->dapm);
 	struct rt722_sdca_priv *rt722 = snd_soc_component_get_drvdata(component);
+	bool acer = rt722->quirks & RT722_QUIRK_ACER_SFP14_55;
 	unsigned char ps0 = 0x0, ps3 = 0x3;
 
 	switch (event) {
 	case SND_SOC_DAPM_POST_PMU:
 		regmap_write(rt722->regmap,
-			SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT_PDE23,
+			SDW_SDCA_CTL(FUNC_NUM_AMP, rt722->amp_pde,
 				RT722_SDCA_CTL_REQ_POWER_STATE, 0), ps0);
-		rt722_pde_transition_delay(rt722, FUNC_NUM_AMP, RT722_SDCA_ENT_PDE23, ps0);
+		rt722_pde_transition_delay(rt722, FUNC_NUM_AMP, rt722->amp_pde, ps0);
+		if (acer) {
+			/* EAPD high, then let the amp settle before the stream */
+			rt722_sdca_acer_sfp14_55_eapd(rt722, true);
+			msleep(80);
+		}
 		break;
 	case SND_SOC_DAPM_PRE_PMD:
+		/* EAPD low before the amp is powered down, to avoid a pop */
+		if (acer)
+			rt722_sdca_acer_sfp14_55_eapd(rt722, false);
 		regmap_write(rt722->regmap,
-			SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT_PDE23,
+			SDW_SDCA_CTL(FUNC_NUM_AMP, rt722->amp_pde,
 				RT722_SDCA_CTL_REQ_POWER_STATE, 0), ps3);
-		rt722_pde_transition_delay(rt722, FUNC_NUM_AMP, RT722_SDCA_ENT_PDE23, ps3);
+		rt722_pde_transition_delay(rt722, FUNC_NUM_AMP, rt722->amp_pde, ps3);
 		break;
 	}
 	return 0;
@@ -1629,6 +1702,7 @@ static struct snd_soc_dai_driver rt722_sdca_dai[] = {
 
 int rt722_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave *slave)
 {
+	const struct dmi_system_id *dmi_id;
 	struct rt722_sdca_priv *rt722;
 
 	rt722 = devm_kzalloc_obj(dev, *rt722);
@@ -1662,6 +1736,18 @@ int rt722_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 		rt722->fu1e_mixer_mute[2] = rt722->fu1e_mixer_mute[3] = true;
 	rt722->cae_update_done = 0;
 
+	dmi_id = dmi_first_match(rt722_sdca_quirk_table);
+	if (dmi_id) {
+		rt722->quirks = (unsigned long)dmi_id->driver_data;
+		dev_info(dev, "%s: applying quirks 0x%lx for %s\n",
+			 __func__, rt722->quirks, dmi_id->ident);
+	}
+
+	if (rt722->quirks & RT722_QUIRK_ACER_SFP14_55)
+		rt722->amp_pde = RT722_SDCA_ENT_PDE41;
+	else
+		rt722->amp_pde = RT722_SDCA_ENT_PDE23;
+
 	return devm_snd_soc_register_component(dev,
 			&soc_sdca_dev_rt722, rt722_sdca_dai, ARRAY_SIZE(rt722_sdca_dai));
 }
@@ -1752,9 +1838,13 @@ static void rt722_sdca_amp_preset(struct rt722_sdca_priv *rt722)
 		/* W1C Trigger Calibration */
 		rt722_sdca_index_write(rt722, RT722_VENDOR_CALI, RT722_DC_CALIB_CTRL,
 			0xf02d);
-		/* Set DAC02/ClassD power entity floating control */
-		rt722_sdca_index_write(rt722, RT722_VENDOR_HDA_CTL, RT722_AMP_PDE_FLOAT_CTL,
-			0x2323);
+		if (rt722->quirks & RT722_QUIRK_ACER_SFP14_55) {
+			rt722_sdca_acer_sfp14_55_preset(rt722);
+		} else {
+			/* Set DAC02/ClassD power entity floating control */
+			rt722_sdca_index_write(rt722, RT722_VENDOR_HDA_CTL,
+				RT722_AMP_PDE_FLOAT_CTL, 0x2323);
+		}
 		/* Set EAPD high */
 		rt722_sdca_index_write(rt722, RT722_VENDOR_HDA_CTL, RT722_EAPD_CTL,
 			0x0002);
diff --git a/sound/soc/codecs/rt722-sdca.h b/sound/soc/codecs/rt722-sdca.h
index 105aa9bc5706..d59bdb4e1a5e 100644
--- a/sound/soc/codecs/rt722-sdca.h
+++ b/sound/soc/codecs/rt722-sdca.h
@@ -45,6 +45,8 @@ struct  rt722_sdca_priv {
 	bool fu1e_mixer_mute[4];
 	int hw_vid;
 	int cae_update_done;
+	unsigned long quirks;
+	unsigned char amp_pde;
 };
 
 struct rt722_sdca_dmic_kctrl_priv {
@@ -70,6 +72,7 @@ struct rt722_sdca_dmic_kctrl_priv {
 #define RT722_JD_CTRL1				0x09
 #define RT722_MISC_CTRL2			0x0d
 #define RT722_LDO2_3_CTL1			0x0e
+#define RT722_AMP_EAPD_CTL			0x10
 #define RT722_LDO1_CTL				0x1a
 #define RT722_HP_JD_CTRL			0x24
 #define RT722_CLSD_CTRL2			0x38
@@ -160,6 +163,10 @@ struct rt722_sdca_dmic_kctrl_priv {
 /* DAC DC offset calibration control-1 (0x01)(NID:58h) */
 #define RT722_PDM_DC_CALIB_STATUS (0x1 << 15)
 
+/* AMP EAPD control (0x10)(NID:20h) */
+#define RT722_EAPD_SEL_REG			BIT(9)
+#define RT722_EAPD_OUT_HIGH			BIT(8)
+
 #define RT722_EAPD_HIGH				0x2
 #define RT722_EAPD_LOW				0x0
 
@@ -197,6 +204,7 @@ struct rt722_sdca_dmic_kctrl_priv {
 #define RT722_SDCA_ENT_USER_FU1E		0x1e
 #define RT722_SDCA_ENT_FU15			0x15
 #define RT722_SDCA_ENT_PDE23			0x23
+#define RT722_SDCA_ENT_PDE41			0x41
 #define RT722_SDCA_ENT_PDE40			0x40
 #define RT722_SDCA_ENT_PDE11			0x11
 #define RT722_SDCA_ENT_PDE12			0x12
-- 
2.56.1

