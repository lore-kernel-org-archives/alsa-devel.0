Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C731606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ORSu/HAB;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ae+/pfQD
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C49C0601FD;
	Wed, 30 Dec 2026 11:03:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C49C0601FD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798625000;
	bh=LJOam+nJH9Q+T6zJqdjieq6CMVIIG38uasjiY61G47Y=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=ORSu/HABNGN7OZgNUH9RBfkoOoYRIUqUC1hp46F06uDNX3dLHVYLHP6BZ9xYPgBzQ
	 zOhphQqWsanEjaqpQ+6/ft79YIEcxG89o/h6+05aodcYa1rRbCNxtsCbzv6y7Sp1Ak
	 W0t5zawDL9DGFuRzN7pjCHyYnOi5ZyzviU8K0sgY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4BC0FF80606; Wed, 30 Dec 2026 11:02:51 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DCF28F805FE;
	Wed, 30 Dec 2026 11:02:50 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 35150F80571; Wed, 30 Dec 2026 11:02:46 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798624961;
	b=FJdwgcF44q0RkSrncH7w9wJUNZBwhTEjR8JvMEYDADpMflel8XKA502X1gipzofeI+ie
	 S0zHjbkIp+GOhyTjCRF1STVPXNrksSYHOPcGlV03lrh7PjgdPd+3IuqRqZYv2ReR6GMYq
	 VTB3P5Xt0FNqeggRrszAviUq+6ZXTq5BuTasBZMKNnBF3XvrgT9FfzryqzWJK9ge0m7HU
	 lcSgaI8da9A5JQohpj6IENBMdptdOuIYDv+4yUVIa7NN6aowWrs1M/DwoD7iU59ERHqei
	 isYShExMzE6/Wc4yVf4SYtEY+wq25Rsu3y3NI7SWVxz5xARCj9iLc6X2HOSbb7y6+wQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798624961;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=LJOam+nJH9Q+T6zJqdjieq6CMVIIG38uasjiY61G47Y=;
	b=dxcbj5KE6T9xfsyqDl/yAnZuvnRdccBDNCXwI9TwXR515KKMSPpLdLvfcnRFytekiLeB
	 6NCTGxbEMaZjrry20ZeoFoQ0a4NVcuT0oz4hvq25GrbHKiWvH+WKaMuoOB3BAO9B3qS8s
	 /+BJgMnYurlmnp/N7+BILEcRXjU4gxNY4KvkAAF20WndRjoMiR95FsM9P1jMttYIj6vjK
	 Bh6OI3hSmarOYd5bVMoU82XX0j/jy3zx1r5rV5pFnW8uxHzhHl8QvYYkUzYFXtlMFmX4F
	 OGHjatGlL6YhtXvz9WJJKXRniIdXZEk4xnzXpBe9RyJS8LKzS7xcp3fI+vxX72x/ZNQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b="ae+/pfQD";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 46BD2F8007E
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 11:02:38 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 46BD2F8007E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=ae+/pfQD
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BUA2TPK04071503,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798624949; bh=mPFZ49BFTzO+mumRs7rCSmW8k+p6UUJw6Vj+ylqiawA=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=ae+/pfQDjGNpfzqIxcw11VuBAjN454dL2vKeeeokMVqM6TR5TSUPko+L7UqUBjnAr
	 unWyNURPUGN608ONjJrkF/oXFYGs7r3Y8o/lxEZmmGKDDT1Gk/K+4wDRwtBKL6xVTq
	 qeDIbD0u75LXcrUBpiHlvZpYSz5Knyv7vYDixD8CFM7o6K6WMN2+XUck7367taicS6
	 HyJoZFziw8LkP7xMXY2mM366bCQoCq1z5sMUF17UCEZh9dVtVMZR2j1H8Hlru3WePo
	 Ti3Tf4TW1DxHXSnrueMpgI6K7kJDDDMAtMMZQhGIWIxAdkz2OaQu2Q6y1GMgwdw9YU
	 w9olKg9ITSRhA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BUA2TPK04071503
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 18:02:29 +0800
Received: from RTKEXHMBS04.realtek.com.tw (10.21.1.54) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 18:02:29 +0800
Received: from sw-server.localdomain (172.24.54.4) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 18:02:29 +0800
From: <jack.yu@realtek.com>
To: <broonie@kernel.org>, <lgirdwood@gmail.com>
CC: <alsa-devel@alsa-project.org>, <lars@metafoo.de>, <flove@realtek.com>,
	<oder_chiou@realtek.com>, <shumingf@realtek.com>, <derek.fang@realtek.com>,
	Jack Yu <jack.yu@realtek.com>
Subject: [PATCH] ASoC: rt1320-sdw: Keep phase sync disabled on Google Hekla
Date: Wed, 30 Dec 2026 18:01:56 +0800
Message-ID: <20261230100156.2771198-1-jack.yu@realtek.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
Message-ID-Hash: VYBRDCO67RGX37D55QPBBZVDXH7DUCSP
X-Message-ID-Hash: VYBRDCO67RGX37D55QPBBZVDXH7DUCSP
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VYBRDCO67RGX37D55QPBBZVDXH7DUCSP/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jack Yu <jack.yu@realtek.com>

Enabling the phase sync (0xc047[7]) causes a pop noise on
Google Hekla.

Add a DMI quirk for Hekla. With the quirk, the driver no longer
enables phase sync after calibration, advance mode setting and RAE
loading, so it stays disabled on Hekla. Other platforms still
enable it as before.

Signed-off-by: Jack Yu <jack.yu@realtek.com>
---
 sound/soc/codecs/rt1320-sdw.c | 30 ++++++++++++++++++++++++++----
 sound/soc/codecs/rt1320-sdw.h |  1 +
 2 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/rt1320-sdw.c b/sound/soc/codecs/rt1320-sdw.c
index c7e0e481a12e..4a2fa681cbe1 100644
--- a/sound/soc/codecs/rt1320-sdw.c
+++ b/sound/soc/codecs/rt1320-sdw.c
@@ -36,6 +36,17 @@ static const struct dmi_system_id rt1320_dmi_platform_quirks[] = {
 	{}
 };
 
+static const struct dmi_system_id rt1320_sdca_quirk_table[] = {
+	{
+		.ident = "Google Hekla",
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Google"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Hekla")
+		},
+	},
+	{}
+};
+
 /*
  * The 'blind writes' is an SDCA term to deal with platform-specific initialization.
  * It might include vendor-specific or SDCA control registers.
@@ -1271,6 +1282,12 @@ static unsigned long long rt1320_rsgain_to_rsratio(struct rt1320_sdw_priv *rt132
 	return result;
 }
 
+static void rt1320_phase_sync_restore(struct rt1320_sdw_priv *rt1320)
+{
+	regmap_update_bits(rt1320->regmap, 0xc047, 0x80,
+			   rt1320->amp_dmi_quirk ? 0x00 : 0x80);
+}
+
 static void rt1320_pr_read(struct rt1320_sdw_priv *rt1320, unsigned int reg, unsigned int *val)
 {
 	unsigned int byte3, byte2, byte1, byte0;
@@ -1581,7 +1598,7 @@ static int rt1320_set_advancemode(struct rt1320_sdw_priv *rt1320)
 _restore_:
 	if (is_va2) {
 		regmap_update_bits(rt1320->regmap, 0xc044, 0xe0, 0xe0);
-		regmap_update_bits(rt1320->regmap, 0xc047, 0x80, 0x80);
+		rt1320_phase_sync_restore(rt1320);
 		regmap_update_bits(rt1320->regmap, 0xd53b, 0x40, 0x40);
 		regmap_write(rt1320->regmap, 0xc570, reg_c570);
 		regmap_write(rt1320->regmap, 0xc5fb, reg_c5fb);
@@ -1839,7 +1856,7 @@ static void rt1320_calibrate(struct rt1320_sdw_priv *rt1320)
 	rt1320_pde_transition_delay(rt1320, FUNC_NUM_AMP, RT1320_SDCA_ENT_PDE23, 0x03);
 
 	if (rt1320->dev_id == RT1321_DEV_ID) {
-		regmap_update_bits(rt1320->regmap, 0xc047, 0x80, 0x80);
+		rt1320_phase_sync_restore(rt1320);
 		if (is_va2) {
 			regmap_update_bits(rt1320->regmap, 0xd53b, 0x40, 0x40);
 			regmap_write(rt1320->regmap, 0xc570, reg_c570);
@@ -2196,8 +2213,7 @@ static int rt1320_rae_load(struct rt1320_sdw_priv *rt1320)
 		regmap_update_bits(rt1320->regmap, 0x20005818, 0x80, 0x80);
 		/* RAE run */
 		regmap_update_bits(rt1320->regmap, 0x2000301c, 0x01, 0x01);
-		/* Phase sync enable */
-		regmap_update_bits(rt1320->regmap, 0xc047, 0x80, 0x80);
+		rt1320_phase_sync_restore(rt1320);
 		if (rt1320->version_id == RT1321_VA2)
 			regmap_update_bits(rt1320->regmap, 0xd53b, 0x40, 0x40);
 		break;
@@ -3871,6 +3887,7 @@ static int rt1320_sdw_init(struct device *dev, struct regmap *regmap,
 				struct regmap *mbq_regmap, struct sdw_slave *slave)
 {
 	struct rt1320_sdw_priv *rt1320;
+	const struct dmi_system_id *dmi_id;
 	int ret;
 
 	rt1320 = devm_kzalloc_obj(dev, *rt1320);
@@ -3902,6 +3919,11 @@ static int rt1320_sdw_init(struct device *dev, struct regmap *regmap,
 	rt1320->use_acpi_init_table =
 		!!dmi_check_system(rt1320_dmi_platform_quirks);
 
+	dmi_id = dmi_first_match(rt1320_sdca_quirk_table);
+	rt1320->amp_dmi_quirk = !!dmi_id;
+	if (dmi_id)
+		dev_info(dev, "%s: keep the phase sync disabled\n", dmi_id->ident);
+
 	INIT_WORK(&rt1320->load_dspfw_work, rt1320_load_dspfw_work);
 
 	ret =  devm_snd_soc_register_component(dev,
diff --git a/sound/soc/codecs/rt1320-sdw.h b/sound/soc/codecs/rt1320-sdw.h
index 7a1bff24dbbf..56b53c83812f 100644
--- a/sound/soc/codecs/rt1320-sdw.h
+++ b/sound/soc/codecs/rt1320-sdw.h
@@ -234,6 +234,7 @@ struct rt1320_sdw_priv {
 	struct sdw_bpt_msg bra_msg;
 	unsigned short l_adv_gain, r_adv_gain;
 	bool comp_mode_en;
+	bool amp_dmi_quirk;
 };
 
 #endif /* __RT1320_SDW_H__ */
-- 
2.56.1

