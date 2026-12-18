Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5D3606A31D
	for <alsa-devel@archiver.kernel.org>; Fri, 18 Dec 2026 05:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=tsPsOKqG;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rTJL1Kd1
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 78A46601F6;
	Fri, 18 Dec 2026 06:28:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 78A46601F6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797571732;
	bh=XsLUdFo//dq821MZ31KrZDUudgTLi+4x90PxPuyQPAg=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=tsPsOKqGu2aYAGXOF5MpDybtwJsvuBoai7fuYax+2vuH3KYlW+FpxGum1Xv7+gaMu
	 Cli9aoK9TKhq93pgYZQ8gfDp7yKPpQ+P0SL41PyRxCE8NGRJcIgKqWYfgz+NzhydPL
	 C8o8MojN9KcUOpHn4y861IqNZ8wnMej+juNGOxb8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 68106F8051F; Fri, 18 Dec 2026 06:28:18 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2F8BDF80621;
	Fri, 18 Dec 2026 06:28:18 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id ECFAFF80538; Fri, 18 Dec 2026 06:28:11 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797571690;
	b=lLyD5XrPSbSBHjuRRwfyzUytNiLlBPhOjffCEdt0RSPr+kAMqGofZN4o2YX42OsFQtmW
	 nyQ0p5xUBHhvN9Asd+QZMLfYB35xujuyEkNGeJFktXxOjx7/mzBOmNEAr9Pfx9AHmGhQR
	 k+YvmyYuomZ5Zem52+LPDu2//4QjiW7MvaEoVI4MGP7Hfabi5qTCTgOneIwunQKRe8mCT
	 fLNaZ2a+q//MOzy73kipFLgjnEdYNQS5n5wa1EQ8v4MxMF21OR5w5Q0VEVjuiH+hF9OTk
	 5uJSP7KDsftVffqkffGfm48SPMft2Vyamtpckp6aRYmJF1dXiWwOgC5TdDa1trsJyeA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797571690;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=XsLUdFo//dq821MZ31KrZDUudgTLi+4x90PxPuyQPAg=;
	b=dM02J9Sg1fcBWooNJJj9z6ByMYD3gbBA4aRX3f/ndDt9P/8xmqj5gKUujYohyKVK7n91
	 6mz5IX5MXl6YYJi/TuezsiZprxOFyaAEOXacwHfWRov0ePjf9Pidg0Scp/Lz95oDgjSKK
	 PTyx+WJzN+91hehCyF5YRN+xneJDn9ycXHKhnWqCpd/WdLN+tN+TYSEfgbrBnGqyWP2JX
	 XA1ZZ0OJaSj3dPI+AWFLaPAOBCPRyqRrpI9ZDcrb627OT3fypHy8EtEy/0mDBfR5++FsH
	 oTNDsSTgcFcKLeD28IGcfF1h8oFmefx0WjDc5Qdhews2GqsXnhvAo4TauT2OMG2mK+w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=rTJL1Kd1;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 179F6F80073
	for <alsa-devel@alsa-project.org>; Fri, 18 Dec 2026 06:28:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 179F6F80073
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=rTJL1Kd1
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BI5S0UM02267717,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797571680; bh=ApQdSbt/D5Zbog9QOZkankGQhu/dyYP9UzNFsanaHCY=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=rTJL1Kd1qSkqTBQsRwXR9xLgfkcPH/Cu0ORAdjB07BtxZYMsF517wVXbNSfilei5C
	 mHXb08GrOsFnSI2HImFidqQTMtSVrTFS6DOPosx734j2wWDp5EQHfx81N+nb0Lfsmy
	 j1NuW9iKxRsQpDrHsoCj/ZY8BJwk8B35AEXwe9bpPStIxLI04W0JQuqVgM78ldDxQ6
	 pTW3m1b1kz9pvh3uKY4QQxrernJ6RCo8u/6F87LEbtOAehElNoHsHG7bSPxs2XhqI8
	 NnuwMp1sNuX6NdfJM7o3r1XJFo++eclQkWusq9pyHj1uKRDg6OzBtEMS25C9ViS3pP
	 ni7+R1gc5TPjg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BI5S0UM02267717
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 13:28:00 +0800
Received: from RTKEXHMBS04.realtek.com.tw (10.21.1.54) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 13:28:00 +0800
Received: from sw-server.localdomain (172.24.54.4) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 13:28:00 +0800
From: <jack.yu@realtek.com>
To: <broonie@kernel.org>, <lgirdwood@gmail.com>
CC: <alsa-devel@alsa-project.org>, <lars@metafoo.de>, <flove@realtek.com>,
	<oder_chiou@realtek.com>, <shumingf@realtek.com>, <derek.fang@realtek.com>,
	Jack Yu <jack.yu@realtek.com>
Subject: [PATCH] ASoC: rt721-sdca: Add a kcontrol to adjust impedance sensing
Date: Fri, 18 Dec 2026 13:27:56 +0800
Message-ID: <20261218052756.1072010-1-jack.yu@realtek.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
Message-ID-Hash: UG67VYBNR5EIWFN3KMQKSVC54RNAQAMY
X-Message-ID-Hash: UG67VYBNR5EIWFN3KMQKSVC54RNAQAMY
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UG67VYBNR5EIWFN3KMQKSVC54RNAQAMY/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jack Yu <jack.yu@realtek.com>

Kcontrol "Impedance Sensing OnOff" is added to support impedance
sensing adjustment.

Signed-off-by: Jack Yu <jack.yu@realtek.com>
---
 sound/soc/codecs/rt721-sdca.c | 45 +++++++++++++++++++++++++++++++++++
 sound/soc/codecs/rt721-sdca.h |  1 +
 2 files changed, 46 insertions(+)

diff --git a/sound/soc/codecs/rt721-sdca.c b/sound/soc/codecs/rt721-sdca.c
index 8bca6b553977..68e05fde29fb 100644
--- a/sound/soc/codecs/rt721-sdca.c
+++ b/sound/soc/codecs/rt721-sdca.c
@@ -1054,6 +1054,49 @@ static int rt721_sdca_fu0f_capture_put(struct snd_kcontrol *kcontrol,
 	return changed;
 }
 
+static int rt721_imp_onoff_get(struct snd_kcontrol *kcontrol,
+			struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct rt721_sdca_priv *rt721 = snd_soc_component_get_drvdata(component);
+
+	ucontrol->value.integer.value[0] = rt721->imp_off;
+
+	return 0;
+}
+
+static int rt721_imp_onoff_put(struct snd_kcontrol *kcontrol,
+		struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct rt721_sdca_priv *rt721 = snd_soc_component_get_drvdata(component);
+	int prev_imp_off, changed = 0, ret;
+
+	if (!rt721->hw_init)
+		return 0;
+
+	ret = pm_runtime_resume_and_get(component->dev);
+	if (ret < 0)
+		return ret;
+
+	prev_imp_off = rt721->imp_off;
+	rt721->imp_off = ucontrol->value.integer.value[0];
+
+	if (rt721->imp_off == 1)
+		rt_sdca_index_update_bits(rt721->mbq_regmap, RT721_CAP_PORT_CTRL,
+			RT721_HP_AMP_2CH_CAL1, 0x0400, 0x0000);
+	else
+		rt_sdca_index_update_bits(rt721->mbq_regmap, RT721_CAP_PORT_CTRL,
+			RT721_HP_AMP_2CH_CAL1, 0x0400, 0x0400);
+
+	changed = (rt721->imp_off != prev_imp_off) ? 1 : 0;
+
+	pm_runtime_mark_last_busy(component->dev);
+	pm_runtime_put_autosuspend(component->dev);
+
+	return changed;
+}
+
 static int rt721_sdca_fu_info(struct snd_kcontrol *kcontrol,
 	struct snd_ctl_elem_info *uinfo)
 {
@@ -1171,6 +1214,8 @@ static const struct snd_kcontrol_new rt721s_sdca_controls[] = {
 		SDW_SDCA_CTL(FUNC_NUM_AMP, RT721_SDCA_ENT_USER_FU06,
 			RT721_SDCA_CTL_FU_VOLUME, CH_R), 0, 0x57, 0,
 		rt721_sdca_set_gain_get, rt721_sdca_set_gain_put, out_vol_tlv_s),
+	SOC_SINGLE_EXT("Impedance Sensing OnOff", SND_SOC_NOPM, 0, 1, 0,
+		rt721_imp_onoff_get, rt721_imp_onoff_put),
 };
 
 static const struct snd_kcontrol_new rt721u_sdca_controls[] = {
diff --git a/sound/soc/codecs/rt721-sdca.h b/sound/soc/codecs/rt721-sdca.h
index 2ae68ce3fde2..b594fd97219f 100644
--- a/sound/soc/codecs/rt721-sdca.h
+++ b/sound/soc/codecs/rt721-sdca.h
@@ -46,6 +46,7 @@ struct  rt721_sdca_priv {
 	bool fu1e_mixer_mute[4];
 	int wf_id;
 	int hw_vid;
+	int imp_off;
 };
 
 struct rt721_sdca_dmic_kctrl_priv {
-- 
2.56.1

