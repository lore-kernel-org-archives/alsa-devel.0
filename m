Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D414A606A31F
	for <alsa-devel@archiver.kernel.org>; Thu, 31 Dec 2026 03:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ruiPgeUW;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=VuS25HHj
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9A76160209;
	Thu, 31 Dec 2026 04:07:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9A76160209
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798686440;
	bh=yh47ABq7nu7NbEv4W3cMZ/113mQg73tJC1qDUcF3Bqg=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=ruiPgeUWmRXQ0TkbkuIo6ny0OnT5NVBD3Vvb6oeELCr5ZtYe1LOLlwpnGkFmlFeGX
	 d+zXNYa+UQBapXlLOAtPrzVfVzVZVcBGXOn5llcpOsWIxJtLme9TPNn5Z14d7ayD3g
	 604oF/OD13Vlf3l0EOO8OcfT7IBow5AYUQVe1oAs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A54FBF80603; Thu, 31 Dec 2026 04:06:52 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 6A7FFF80600;
	Thu, 31 Dec 2026 04:06:52 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F2647F8053D; Thu, 31 Dec 2026 04:06:46 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798686402;
	b=QyCpUZCpYcu9Wcj6syNxHJaK04eBp0B8cy4xUpSvMtQN2uSG4ySVbkkwHsmaX4KyTHCz
	 2FI2KNCN0LevL4cC5ApAS+dMLqDbJ5Hxv/01t3mMF5qTQZY7s55UOm+3m9jHvaxtfDmG2
	 +Ss9UTVU0xyq92G9IT1dPRt+jExemovQSJCR/eyvzM5VwOOgP9ey1U08JpIC26uUsej5t
	 //VYbGU+Qi5djnmQ7x6PLPgLTX3PMCMbvPQv9BzaTN/SfmRcsXA+ECLNbOxuLC7jwV8Tj
	 lLFKBSV8d133YPEHW/CYcDBGG0GEpmbcz+ji9V7n9N5ymNr8TPJd/A/lQ5a+nr/n3/Q==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798686402;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=yh47ABq7nu7NbEv4W3cMZ/113mQg73tJC1qDUcF3Bqg=;
	b=mU1ky8chhqLOqiP9Or/aDSFZ2dl8ZzvkErjsxyTa92McfF3Hqxdwl/op+XHgtA9IFYwZ
	 R0HE5KpNosMczayB0hIJfEKpU2BJKRDAmz71i+3euj5CVRKEhZjt7GlPKaHfa407WR+Pa
	 rGWnhEojJXd8czdU/jUqu3xmYd7mZFhx+jmRtbQ3ESF5oSxKUbb9BxZLTd9Yaf/uCApXA
	 EEe/GG+meJCGDfafiy7fbnIu0/YRAqM8XnMzu57JkiOirVf1jhvvi2XFHfq7wzteybjzx
	 81onshwGn+mNfCxq5JiDlcZeR4ZT4BStNOz22bfXFpQwyOY+QzuGNIznzfpximKQ2Ow==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=VuS25HHj;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 12A1FF8007E
	for <alsa-devel@alsa-project.org>; Thu, 31 Dec 2026 04:06:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 12A1FF8007E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=VuS25HHj
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV36WxoC483517,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798686392; bh=nhSWGCT+PS4NCpYOhA2rdpQR9JRa8ylfwH/R+wPJ3KM=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=VuS25HHj6Cc6zEDQc7rFpti5wpe9W91dejBYicSQB91521kjYG9UNVFIbTuKd0EVj
	 +oyI8cUaN2xxg3n/hYGocx9aoXVVfUIrurxK7CE7V2xIsRFMKKDKP6ZXFgPUDDxemH
	 pm1y064j9NZDmBo/56ptAg01QaB/+4UoFMFeVvkKkdikPpjcIvEu2WnPwU7rlDxrgS
	 JQmXOGA8jziXsVPZqh6N7cpqhXc5jGlsRx8FUKBmrSEI9sRuGu9MqYLtGUrSkEJ9yl
	 6r9TtW2iakGQ1JWYR8H1pvgH/GWEKOf2r9XU1FtoEv5cgE7D8pitbuAxsG+ldQ8kxO
	 XMKjUVADQvTig==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV36WxoC483517
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 11:06:32 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 11:06:32 +0800
Received: from sw-server.localdomain (172.24.54.4) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 11:06:32 +0800
From: <jack.yu@realtek.com>
To: <broonie@kernel.org>, <lgirdwood@gmail.com>
CC: <alsa-devel@alsa-project.org>, <lars@metafoo.de>, <flove@realtek.com>,
	<oder_chiou@realtek.com>, <shumingf@realtek.com>, <derek.fang@realtek.com>,
	Jack Yu <jack.yu@realtek.com>
Subject: [PATCH] ASoC: rt721-sdca: Register the component after the first
 attach
Date: Thu, 31 Dec 2026 11:06:24 +0800
Message-ID: <20261231030624.2853918-1-jack.yu@realtek.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
Message-ID-Hash: ZFLMHCMAV6XOJDHQT5BBE5ZOTI7URELJ
X-Message-ID-Hash: ZFLMHCMAV6XOJDHQT5BBE5ZOTI7URELJ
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZFLMHCMAV6XOJDHQT5BBE5ZOTI7URELJ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jack Yu <jack.yu@realtek.com>

The range of the FU05/FU06 playback volume controls depends on wf_id,
which can only be read once the codec has attached. The component is
registered in the driver probe, so if the card binds first, an RT721_S
gets the RT721_U range and the volume is 27 dB too low.

The controls cannot be added later either, as user space reads the
control list only once when the card appears.

Register the component from a work item queued by
rt721_sdca_io_init(), as cs35l56 does in commit 1d80a4792f1d ("ASoC:
cs35l56: Fix probe deadlock waiting for SoundWire enumeration"). Also:
- retry reading wf_id, and give up on the attach if it fails;
- return errors from adding the controls;
- retry the jack detection until the card is instantiated;
- unregister the component in the driver remove;
- stop registering components once a reboot has started, as cs35l56
  does.

The reboot handling follows commit 883e78c9e600 ("ASoC: cs35l56: Fix
race between kexec and snd_soc_register_component()").

The card now only appears once the codec has attached.

Fixes: 7325b35a12d7 ("ASoC: rt721: Add support for the RT721_U and RT718 codec variants")

Signed-off-by: Jack Yu <jack.yu@realtek.com>
---
 sound/soc/codecs/rt721-sdca-sdw.c |  30 ++++++-
 sound/soc/codecs/rt721-sdca.c     | 142 ++++++++++++++++++++++++++----
 sound/soc/codecs/rt721-sdca.h     |   6 ++
 3 files changed, 158 insertions(+), 20 deletions(-)

diff --git a/sound/soc/codecs/rt721-sdca-sdw.c b/sound/soc/codecs/rt721-sdca-sdw.c
index ee29f57272e3..250c976815b5 100644
--- a/sound/soc/codecs/rt721-sdca-sdw.c
+++ b/sound/soc/codecs/rt721-sdca-sdw.c
@@ -11,6 +11,7 @@
 #include <linux/device.h>
 #include <linux/module.h>
 #include <linux/pm_runtime.h>
+#include <linux/reboot.h>
 #include <linux/soundwire/sdw_registers.h>
 
 #include "rt721-sdca.h"
@@ -478,9 +479,14 @@ static void rt721_sdca_sdw_remove(struct sdw_slave *slave)
 {
 	struct rt721_sdca_priv *rt721 = dev_get_drvdata(&slave->dev);
 
+	/* no more attach events at this point, the work cannot be queued again */
+	cancel_work_sync(&rt721->component_register_work);
 	cancel_delayed_work_sync(&rt721->jack_detect_work);
 	cancel_delayed_work_sync(&rt721->jack_btn_check_work);
 
+	if (rt721->component_registered)
+		snd_soc_unregister_component(&slave->dev);
+
 	if (rt721->first_hw_init)
 		pm_runtime_disable(&slave->dev);
 
@@ -621,7 +627,29 @@ static struct sdw_driver rt721_sdca_sdw_driver = {
 	.ops = &rt721_sdca_slave_ops,
 	.id_table = rt721_sdca_id,
 };
-module_sdw_driver(rt721_sdca_sdw_driver);
+
+static int __init rt721_sdca_sdw_modinit(void)
+{
+	int ret;
+
+	ret = register_reboot_notifier(&rt721_sdca_reboot_notifier);
+	if (ret)
+		return ret;
+
+	ret = sdw_register_driver(&rt721_sdca_sdw_driver);
+	if (ret)
+		unregister_reboot_notifier(&rt721_sdca_reboot_notifier);
+
+	return ret;
+}
+module_init(rt721_sdca_sdw_modinit);
+
+static void __exit rt721_sdca_sdw_modexit(void)
+{
+	sdw_unregister_driver(&rt721_sdca_sdw_driver);
+	unregister_reboot_notifier(&rt721_sdca_reboot_notifier);
+}
+module_exit(rt721_sdca_sdw_modexit);
 
 MODULE_DESCRIPTION("ASoC RT721 SDCA SDW driver");
 MODULE_AUTHOR("Jack Yu <jack.yu@realtek.com>");
diff --git a/sound/soc/codecs/rt721-sdca.c b/sound/soc/codecs/rt721-sdca.c
index 8bca6b553977..3f63da288b76 100644
--- a/sound/soc/codecs/rt721-sdca.c
+++ b/sound/soc/codecs/rt721-sdca.c
@@ -114,9 +114,16 @@ static void rt721_sdca_jack_detect_handler(struct work_struct *work)
 	if (!rt721->hs_jack)
 		return;
 
-	if (!rt721->component->card || !rt721->component->card->instantiated)
+	if (!rt721->component->card)
 		return;
 
+	/* the interrupt is already cleared, do not lose it while the card binds */
+	if (!rt721->component->card->instantiated) {
+		mod_delayed_work(system_power_efficient_wq,
+				 &rt721->jack_detect_work, msecs_to_jiffies(100));
+		return;
+	}
+
 	if (rt721->wf_id == RT721_S) {
 		if (rt721->imp_sensing_ongoing) {
 			dev_dbg(&rt721->slave->dev,
@@ -1744,16 +1751,15 @@ static int rt721_sdca_probe(struct snd_soc_component *component)
 	if (ret < 0 && ret != -EACCES)
 		return ret;
 
+	/* wf_id is known: the component is only registered after io_init */
 	if (rt721->wf_id == RT721_S)
-		snd_soc_add_component_controls(component,
-			rt721s_sdca_controls,
-			ARRAY_SIZE(rt721s_sdca_controls));
-	else
-		snd_soc_add_component_controls(component,
+		return snd_soc_add_component_controls(component,
+				rt721s_sdca_controls,
+				ARRAY_SIZE(rt721s_sdca_controls));
+
+	return snd_soc_add_component_controls(component,
 			rt721u_sdca_controls,
 			ARRAY_SIZE(rt721u_sdca_controls));
-
-	return 0;
 }
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt721 = {
@@ -1976,6 +1982,65 @@ static struct snd_soc_dai_driver rt721_sdca_dai[] = {
 	}
 };
 
+/* Keeps components from being registered once a reboot has started */
+static DEFINE_MUTEX(rt721_sdca_component_register_lock);
+static bool rt721_sdca_shutting_down;
+
+static void rt721_sdca_component_register_work(struct work_struct *work)
+{
+	struct rt721_sdca_priv *rt721 =
+		container_of(work, struct rt721_sdca_priv, component_register_work);
+	struct device *dev = &rt721->slave->dev;
+	int ret;
+
+	guard(mutex)(&rt721_sdca_component_register_lock);
+
+	if (rt721_sdca_shutting_down || rt721->component_registered)
+		return;
+
+	/*
+	 * The card may bind from within snd_soc_register_component(), and any
+	 * error other than -EPROBE_DEFER is final for it. Only register while
+	 * the codec can be accessed, otherwise leave it to the next attach.
+	 */
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0) {
+		dev_err(dev, "%s: failed to resume: %d\n", __func__, ret);
+		return;
+	}
+
+	if (rt721->hw_init) {
+		ret = snd_soc_register_component(dev, &soc_sdca_dev_rt721,
+						 rt721_sdca_dai, ARRAY_SIZE(rt721_sdca_dai));
+		if (ret < 0)
+			dev_err(dev, "%s: failed to register component: %d\n", __func__, ret);
+		else
+			rt721->component_registered = true;
+	} else {
+		dev_dbg(dev, "%s: codec lost, wait for the next attach\n", __func__);
+	}
+
+	pm_runtime_put_autosuspend(dev);
+}
+
+/*
+ * Registering the component can add devices, which must not happen while
+ * device_shutdown() walks the device list. The driver's shutdown callback is
+ * called from that walk, so it would be too late to stop the work there.
+ */
+static int rt721_sdca_reboot_notify(struct notifier_block *nb,
+				    unsigned long action, void *data)
+{
+	guard(mutex)(&rt721_sdca_component_register_lock);
+	rt721_sdca_shutting_down = true;
+
+	return NOTIFY_DONE;
+}
+
+struct notifier_block rt721_sdca_reboot_notifier = {
+	.notifier_call = rt721_sdca_reboot_notify,
+};
+
 int rt721_sdca_init(struct device *dev, struct regmap *regmap,
 			struct regmap *mbq_regmap, struct sdw_slave *slave)
 {
@@ -1998,6 +2063,7 @@ int rt721_sdca_init(struct device *dev, struct regmap *regmap,
 
 	INIT_DELAYED_WORK(&rt721->jack_detect_work, rt721_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt721->jack_btn_check_work, rt721_sdca_btn_check_handler);
+	INIT_WORK(&rt721->component_register_work, rt721_sdca_component_register_work);
 
 	/*
 	 * Mark hw_init to false
@@ -2012,8 +2078,12 @@ int rt721_sdca_init(struct device *dev, struct regmap *regmap,
 		rt721->fu1e_mixer_mute[2] = rt721->fu1e_mixer_mute[3] = true;
 	rt721->wf_id = -1;
 
-	return devm_snd_soc_register_component(dev,
-			&soc_sdca_dev_rt721, rt721_sdca_dai, ARRAY_SIZE(rt721_sdca_dai));
+	/*
+	 * The FU05/FU06 volume range depends on wf_id, which can only be read
+	 * once the codec has attached. rt721_sdca_io_init() queues
+	 * component_register_work, so that the card cannot bind before that.
+	 */
+	return 0;
 }
 
 static void rt721_sdca_reset(struct rt721_sdca_priv *rt721)
@@ -2025,10 +2095,15 @@ static void rt721_sdca_reset(struct rt721_sdca_priv *rt721)
 		RT721_HDA_LEGACY_RESET_CTL, 0x1, 0x1);
 }
 
+/* attempts to read the product number on one attach */
+#define RT721_ID_READ_TRIES	3
+
 int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 {
 	struct rt721_sdca_priv *rt721 = dev_get_drvdata(dev);
-	int val;
+	unsigned int val;
+	int tries = 0;
+	int ret;
 
 	rt721->disable_irq = false;
 	rt721->imp_sensing_done = false;
@@ -2039,6 +2114,37 @@ int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 
 	regcache_cache_only(rt721->regmap, false);
 	regcache_cache_only(rt721->mbq_regmap, false);
+
+	/*
+	 * The presets and controls depend on wf_id. If it cannot be read, give
+	 * up on this attach before anything is initialized, so that the next
+	 * attach runs the full first-time initialization again. Retry first:
+	 * while the codec stays attached, a next time is not guaranteed.
+	 */
+	if (rt721->wf_id < 0) {
+		do {
+			if (tries)
+				usleep_range(5000, 6000);
+			/* rt_sdca_index_read() would log the unset val on failure */
+			ret = regmap_read(rt721->mbq_regmap,
+					  (RT721_VENDOR_REG << 20) | RT721_JD_PRODUCT_NUM,
+					  &val);
+		} while (ret < 0 && ++tries < RT721_ID_READ_TRIES);
+
+		if (ret < 0) {
+			dev_err(&slave->dev,
+				"%s: failed to read product number after %d attempts: %d\n",
+				__func__, tries, ret);
+			regcache_cache_only(rt721->regmap, true);
+			regcache_cache_only(rt721->mbq_regmap, true);
+			return ret;
+		}
+		rt721->wf_id = (val >> 4) & 0xf;
+		rt721->hw_vid = val & 0xf;
+		dev_dbg(&slave->dev, "%s: wf_id = %d hw_vid = %d\n", __func__,
+			rt721->wf_id, rt721->hw_vid);
+	}
+
 	if (rt721->first_hw_init) {
 		regcache_cache_bypass(rt721->regmap, true);
 		regcache_cache_bypass(rt721->mbq_regmap, true);
@@ -2062,14 +2168,6 @@ int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 
 	pm_runtime_get_noresume(&slave->dev);
 
-	if (rt721->wf_id < 0) {
-		rt_sdca_index_read(rt721->mbq_regmap, RT721_VENDOR_REG,
-			RT721_JD_PRODUCT_NUM, &val);
-		rt721->wf_id = (val >> 4) & 0xf;
-		rt721->hw_vid = val & 0xf;
-		dev_dbg(&slave->dev, "wf_id = %d hw_vid = %d\n", rt721->wf_id, rt721->hw_vid);
-	}
-
 	if (!rt721->first_hw_init)
 		rt721_sdca_reset(rt721);
 
@@ -2096,6 +2194,12 @@ int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 
 	pm_runtime_put_autosuspend(&slave->dev);
 
+	/*
+	 * Registering the component can bind the whole card. Do not do that in
+	 * the SoundWire status thread, other peripherals depend on it to attach.
+	 */
+	queue_work(system_freezable_wq, &rt721->component_register_work);
+
 	dev_dbg(&slave->dev, "%s hw_init complete\n", __func__);
 	return 0;
 }
diff --git a/sound/soc/codecs/rt721-sdca.h b/sound/soc/codecs/rt721-sdca.h
index 2ae68ce3fde2..6bbdaba6dd80 100644
--- a/sound/soc/codecs/rt721-sdca.h
+++ b/sound/soc/codecs/rt721-sdca.h
@@ -8,6 +8,7 @@
 #ifndef __RT721_H__
 #define __RT721_H__
 
+#include <linux/notifier.h>
 #include <linux/pm.h>
 #include <linux/regmap.h>
 #include <linux/soundwire/sdw.h>
@@ -46,6 +47,9 @@ struct  rt721_sdca_priv {
 	bool fu1e_mixer_mute[4];
 	int wf_id;
 	int hw_vid;
+	/* registers the component once wf_id is known */
+	struct work_struct component_register_work;
+	bool component_registered;
 };
 
 struct rt721_sdca_dmic_kctrl_priv {
@@ -313,6 +317,8 @@ enum rt721u_hw_ver {
 	RT721_U_VD = 3,
 };
 
+extern struct notifier_block rt721_sdca_reboot_notifier;
+
 int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave);
 int rt721_sdca_init(struct device *dev, struct regmap *regmap,
 			struct regmap *mbq_regmap, struct sdw_slave *slave);
-- 
2.56.1

