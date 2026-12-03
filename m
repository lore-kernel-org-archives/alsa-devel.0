Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51CD606A322
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=GZPCRZyP;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=M8Fhh4C2
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9AC06602FD;
	Thu,  3 Dec 2026 08:35:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9AC06602FD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796283330;
	bh=8UxFQvrE0JJ/rsGuaNl4i+moVHlFjhFWD+34uv+BgXg=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=GZPCRZyPcNOXD+hiNHwU7nnzqm4HN39/Yctw0u66XFHdieU84D4dywrCxgxyaq1Du
	 L0y2EPkMr7qVRk93FQwiCXnHYcTQHwnLbKh1lqq6QL1HcGAL5/AebyL4Fj585cUO4d
	 93b92cio0vXD4kL88vZ8e691GXuaXz1fKShghp4s=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C5570F80604; Thu,  3 Dec 2026 08:34:57 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id BB8CAF805FF;
	Thu,  3 Dec 2026 08:34:56 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DE041F80552; Thu,  3 Dec 2026 08:34:49 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796283287;
	b=jc9nLPpxNAAOKuATptEwV7ah/6yal1Jd9WKuqDPmvm3xc90o/7VsW0F7JfS9nI8ByFqx
	 wliHlk8ORdq2UQfig6tudFo+yspDNoW7fdde2BaIyO6Vi9dXqOTkXAV2UhAmcxVgf+BWy
	 688iWwEIUJKSxQTaDjJiJ/THRk3YGhPgzwLVY76BDUhiqiOdX8RbqUyW7apGmlBNS+8s9
	 wrg3u/tHz/8o+l972GWIQVmBtbe1u63lBJJiQcJ/CWST60FUEfyuiZ5ic/7AkJUZopD4f
	 gnWH6Mrz/zfCjadvjrQYtcCFHG96blFeXrn/MMsS7tj2yKAgO1uK1C8onjqal28/3Kg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796283287;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=8UxFQvrE0JJ/rsGuaNl4i+moVHlFjhFWD+34uv+BgXg=;
	b=McH3wjObDHlitsMPbhJJJk9VXDu0IsYaFPy9u5S1HZCDwOwyvKo9hNIT6AlAD3DtwKAK
	 xpF9oPRi5XWWsHQLWw22rxAdeUvD/Bakr4TIxWp1IRDUEVO+nKSmqPrpLsOPc4eyMdeGb
	 pD5m/Yublfh9TooINaEpFMjldNFTj1NESOp4xIaBAXqHcjM1sfNIwPzAOu8jIb9zMpW8i
	 6Sv138v/iC3e8BLiNsuvaEpKEqkiby1gmhxE22/FmVELwJj+bD3LwsgV2TCMC436xZF40
	 4d9DZvInpdDvpaslsVXL4aax7bbGL3EX88qXadrfBVUKlA6MUcVR/9RhKMErkETm6xQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=M8Fhh4C2;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 872B1F80217
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 08:34:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 872B1F80217
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=M8Fhh4C2
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B37AKFe81732203,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796281821; bh=kB6KJo93IuCUGukZTglIPgkWktwWFQSmO5glj7BO/VE=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=M8Fhh4C2UmxnfQeAvipcaKtA1BTr+yqRGspqUiDrH3PosS1NVaTTjRNmA3NgESN7y
	 iHdOeeDUGGfug1gGqGEwNi+XcClruSu37vKwUZ559H0kdA8e+bdipdqzP/DYL5krnJ
	 D/JYUAxAd2F3q3xFwSkQ6EIQx3gDPW9UTJHHFr7+w7VgJIale9hx8mYgska6ku8GRV
	 7m1waycI8vOKPWhSj7vsdvwdcCu7H21guB9PZPOYZryxNJQs253fWyLYUj1GaVwWbp
	 33OIQMj5aFGlHvirb/BSUT9eAMJFcJlv2Filb+Qexe1Q2IvgWAPOGdNhDMGwguIWOP
	 GJPUihxiqIahA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B37AKFe81732203
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 15:10:20 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 15:10:20 +0800
Received: from sw-server.localdomain (172.24.54.4) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 3 Dec 2026 15:10:20 +0800
From: <jack.yu@realtek.com>
To: <broonie@kernel.org>, <lgirdwood@gmail.com>
CC: <alsa-devel@alsa-project.org>, <lars@metafoo.de>, <flove@realtek.com>,
        <oder_chiou@realtek.com>, <shumingf@realtek.com>,
        <derek.fang@realtek.com>, Jack Yu <jack.yu@realtek.com>
Subject: [PATCH] ASoC: rt1320-sdw: use ACPI SDCA init table on MSI MS-2631
Date: Thu, 3 Dec 2026 15:10:17 +0800
Message-ID: <20261203071017.3129092-1-jack.yu@realtek.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
Message-ID-Hash: QIGOH3ECOGJBRVKJXFI6VAFY6VCVFJGC
X-Message-ID-Hash: QIGOH3ECOGJBRVKJXFI6VAFY6VCVFJGC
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/QIGOH3ECOGJBRVKJXFI6VAFY6VCVFJGC/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jack Yu <jack.yu@realtek.com>

On the MSI Stealth 16 AI+ (MS-2631), the RT1320 amplifiers stay
silent after a cold boot. The generic rt1320_vc_blind_write[] preset
does not match this board; the BIOS provides a board-specific SDCA
initial settings.
Add a DMI quirk to apply the ACPI table instead, with the same PDE23
sequencing as the generic preset, falling back to it if no table exists.

Signed-off-by: Jack Yu <jack.yu@realtek.com>
---
 sound/soc/codecs/rt1320-sdw.c | 171 +++++++++++++++++++++++++++++++++-
 sound/soc/codecs/rt1320-sdw.h |  10 ++
 2 files changed, 179 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/rt1320-sdw.c b/sound/soc/codecs/rt1320-sdw.c
index 6724012d5c09..9c6c3c203cfd 100644
--- a/sound/soc/codecs/rt1320-sdw.c
+++ b/sound/soc/codecs/rt1320-sdw.c
@@ -11,6 +11,7 @@
 #include <linux/module.h>
 #include <linux/regmap.h>
 #include <linux/dmi.h>
+#include <linux/property.h>
 #include <linux/firmware.h>
 #include <sound/core.h>
 #include <sound/pcm.h>
@@ -19,9 +20,22 @@
 #include <sound/initval.h>
 #include <sound/tlv.h>
 #include <sound/sdw.h>
+#include <sound/sdca.h>
+#include <sound/sdca_function.h>
 #include "rt1320-sdw.h"
 #include "rt-sdw-common.h"
 
+static const struct dmi_system_id rt1320_dmi_platform_quirks[] = {
+	{
+		.ident = "MSI Stealth 16 AI+",
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_BOARD_NAME, "MS-2631"),
+		},
+	},
+	{}
+};
+
 /*
  * The 'blind writes' is an SDCA term to deal with platform-specific initialization.
  * It might include vendor-specific or SDCA control registers.
@@ -2528,6 +2542,151 @@ static void rt1320_vc_preset(struct rt1320_sdw_priv *rt1320)
 	}
 }
 
+static int rt1320_soft_reset(struct rt1320_sdw_priv *rt1320)
+{
+	int ret;
+
+	ret = sdw_write_no_pm(rt1320->sdw_slave, 0xc000, 0x03);
+	if (ret < 0) {
+		dev_warn(&rt1320->sdw_slave->dev, "%s: soft reset failed: %d\n",
+			 __func__, ret);
+		return ret;
+	}
+	msleep(20);
+
+	return 0;
+}
+
+static int rt1320_get_acpi_init_table(struct rt1320_sdw_priv *rt1320)
+{
+	struct sdw_slave *slave = rt1320->sdw_slave;
+	struct device *dev = &slave->dev;
+	struct fwnode_handle *node = NULL;
+	int i, size, ret;
+
+	if (rt1320->acpi_init_table)
+		return 0;
+
+	for (i = 0; i < slave->sdca_data.num_functions; i++) {
+		if (slave->sdca_data.function[i].type == SDCA_FUNCTION_TYPE_SMART_AMP) {
+			node = slave->sdca_data.function[i].node;
+			break;
+		}
+	}
+	if (!node)
+		return -ENODEV;
+
+	size = fwnode_property_count_u8(node, RT1320_SDCA_INIT_TABLE);
+	if (size <= 0)
+		return size ? size : -ENOENT;
+	if (size % sizeof(struct rt1320_init_write))
+		return -EINVAL;
+
+	rt1320->acpi_init_table = devm_kmalloc(dev, size, GFP_KERNEL);
+	if (!rt1320->acpi_init_table)
+		return -ENOMEM;
+
+	ret = fwnode_property_read_u8_array(node, RT1320_SDCA_INIT_TABLE,
+					    (u8 *)rt1320->acpi_init_table, size);
+	if (ret) {
+		devm_kfree(dev, rt1320->acpi_init_table);
+		rt1320->acpi_init_table = NULL;
+		return ret;
+	}
+
+	rt1320->acpi_init_num = size / sizeof(struct rt1320_init_write);
+	dev_dbg(dev, "%s: %d init writes from ACPI\n", __func__, rt1320->acpi_init_num);
+
+	return 0;
+}
+
+static void rt1320_dump_bypass_state(struct rt1320_sdw_priv *rt1320)
+{
+	unsigned int c5c3 = 0, c5c8 = 0;
+
+	regmap_read(rt1320->regmap, 0xc5c3, &c5c3);
+	regmap_read(rt1320->regmap, 0xc5c8, &c5c8);
+
+	dev_dbg(&rt1320->sdw_slave->dev, "%s: c5c3=0x%02x c5c8=0x%02x, DSP bypass: %s\n",
+		__func__, c5c3, c5c8,
+		(c5c3 == 0xf2 && c5c8 == 0x03) ? "yes" : "no");
+}
+
+static int rt1320_write_acpi_init_table(struct rt1320_sdw_priv *rt1320)
+{
+	struct sdw_slave *slave = rt1320->sdw_slave;
+	struct device *dev = &slave->dev;
+	const unsigned int pde23 = SDW_SDCA_CTL(FUNC_NUM_AMP, RT1320_SDCA_ENT_PDE23,
+						RT1320_SDCA_CTL_REQ_POWER_STATE, 0);
+	bool mcu_released = false, ps0 = false;
+	unsigned int addr, val, retry, tmp = 0;
+	int i, ret, failed = 0;
+
+	ret = rt1320_get_acpi_init_table(rt1320);
+	if (ret)
+		return ret;
+
+	dev_dbg(dev, "%s: applying ACPI initialization table (%d writes)\n",
+		__func__, rt1320->acpi_init_num);
+
+	for (i = 0; i < rt1320->acpi_init_num; i++) {
+		addr = le32_to_cpu(rt1320->acpi_init_table[i].addr);
+		val = rt1320->acpi_init_table[i].val;
+
+		if (mcu_released && !ps0 && addr >= 0x10000000 && addr < 0x20000000) {
+			for (retry = 200; retry; retry--) {
+				regmap_read(rt1320->regmap, RT1320_KR0_INT_READY, &tmp);
+				if (tmp == 0x1f)
+					break;
+				usleep_range(1000, 1500);
+			}
+			if (!retry)
+				dev_warn(dev, "%s: MCU is NOT ready (0x%x)\n", __func__, tmp);
+
+			regmap_write(rt1320->regmap, pde23, 0x00);
+			rt1320_pde_transition_delay(rt1320, FUNC_NUM_AMP,
+						    RT1320_SDCA_ENT_PDE23, 0x00);
+			ps0 = true;
+		}
+
+		ret = regmap_write(rt1320->regmap, addr, val);
+		if (ret) {
+			failed++;
+			dev_dbg(dev, "%s: write 0x%08x=0x%02x failed: %d\n",
+				__func__, addr, val, ret);
+		}
+
+		if (addr == 0xd486 && !(val & 0x80))
+			mcu_released = true;
+	}
+
+	regmap_write(rt1320->regmap, pde23, 0x03);
+	rt1320_pde_transition_delay(rt1320, FUNC_NUM_AMP, RT1320_SDCA_ENT_PDE23, 0x03);
+
+	if (failed)
+		dev_warn(dev, "%s: %d of %d init writes failed\n",
+			 __func__, failed, rt1320->acpi_init_num);
+
+	rt1320_dump_bypass_state(rt1320);
+
+	return 0;
+}
+
+static void rt1320_vc_board_preset(struct rt1320_sdw_priv *rt1320)
+{
+	int ret;
+
+	if (rt1320->use_acpi_init_table) {
+		ret = rt1320_write_acpi_init_table(rt1320);
+		if (!ret)
+			return;
+		dev_warn(&rt1320->sdw_slave->dev,
+			 "%s: no usable ACPI init table (%d), falling back to generic preset\n",
+			 __func__, ret);
+	}
+	rt1320_vc_preset(rt1320);
+}
+
 static void rt1321_preset(struct rt1320_sdw_priv *rt1320)
 {
 	const struct reg_sequence *blindwrite;
@@ -2575,6 +2734,7 @@ static int rt1320_io_init(struct device *dev, struct sdw_slave *slave)
 {
 	struct rt1320_sdw_priv *rt1320 = dev_get_drvdata(dev);
 	unsigned int amp_func_status, val, tmp;
+	bool force_preset = false;
 
 	if (rt1320->hw_init)
 		return 0;
@@ -2590,6 +2750,10 @@ static int rt1320_io_init(struct device *dev, struct sdw_slave *slave)
 		 */
 		/* update count of parent 'active' children */
 		pm_runtime_set_active(&slave->dev);
+		if (rt1320->use_acpi_init_table) {
+			rt1320_soft_reset(rt1320);
+			force_preset = true;
+		}
 	}
 
 	pm_runtime_get_noresume(&slave->dev);
@@ -2625,13 +2789,13 @@ static int rt1320_io_init(struct device *dev, struct sdw_slave *slave)
 	dev_dbg(dev, "%s amp func_status=0x%x\n", __func__, amp_func_status);
 
 	/* initialization write */
-	if ((amp_func_status & FUNCTION_NEEDS_INITIALIZATION)) {
+	if ((amp_func_status & FUNCTION_NEEDS_INITIALIZATION) || force_preset) {
 		switch (rt1320->dev_id) {
 		case RT1320_DEV_ID:
 			if (rt1320->version_id < RT1320_VC)
 				rt1320_vab_preset(rt1320);
 			else
-				rt1320_vc_preset(rt1320);
+				rt1320_vc_board_preset(rt1320);
 			break;
 		case RT1321_DEV_ID:
 			rt1321_preset(rt1320);
@@ -3735,6 +3899,9 @@ static int rt1320_sdw_init(struct device *dev, struct regmap *regmap,
 		rt1320->fu_mixer_mute[2] = rt1320->fu_mixer_mute[3] = true;
 	rt1320->brown_out = 1;
 
+	rt1320->use_acpi_init_table =
+		!!dmi_check_system(rt1320_dmi_platform_quirks);
+
 	INIT_WORK(&rt1320->load_dspfw_work, rt1320_load_dspfw_work);
 
 	ret =  devm_snd_soc_register_component(dev,
diff --git a/sound/soc/codecs/rt1320-sdw.h b/sound/soc/codecs/rt1320-sdw.h
index 99f8ba6462a4..7a1bff24dbbf 100644
--- a/sound/soc/codecs/rt1320-sdw.h
+++ b/sound/soc/codecs/rt1320-sdw.h
@@ -127,6 +127,13 @@ enum rt1321_version_id {
 #define RT1321_CMD_PARAM_ADDR 0x3fc2d310
 #define RT1321_DSPFW_STATUS_ADDR 0x3fc2dfc4
 
+#define RT1320_SDCA_INIT_TABLE "mipi-sdca-function-initialization-table"
+
+struct rt1320_init_write {
+	__le32 addr;
+	u8 val;
+} __packed;
+
 /* moudleid + commandtype + reserved1 + commandlength */
 #define RT1320_FW_CMD_HDR_SIZE 8
 
@@ -220,6 +227,9 @@ struct rt1320_sdw_priv {
 	bool cali_done;
 	bool fw_load_done;
 	bool rae_update_done;
+	bool use_acpi_init_table;
+	struct rt1320_init_write *acpi_init_table;
+	int acpi_init_num;
 	struct work_struct load_dspfw_work;
 	struct sdw_bpt_msg bra_msg;
 	unsigned short l_adv_gain, r_adv_gain;
-- 
2.55.0

