Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 781E1606A31A
	for <alsa-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=SZl/HLx6;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sdnwohMx
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7D5B160205;
	Thu, 24 Dec 2026 07:44:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7D5B160205
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798094667;
	bh=FQPjMJZaI5RHNdEGE9N/0tNO5QigfeIIbuJjI8r1G2M=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=SZl/HLx6pr1ohNvAd/sIXAhRHzaz8n94l2mLdVYUzd96J37BhvPdgIKAiwbs5BKz1
	 UbsAsjfoADPmZ26yOOjWiQE8EvWmFF4ELcEywynvZYb/HSN/P3YQzuNBmxFFeOhURu
	 v3G4WRh8bLhrLGaKNgQ7aleLTnU1HxFTZcNyfIZw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 657E4F805FF; Thu, 24 Dec 2026 07:43:51 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 35694F805F0;
	Thu, 24 Dec 2026 07:43:51 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BAAD5F8055B; Thu, 24 Dec 2026 07:43:46 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798094624;
	b=oZNQFhMNhJJvj1Ukc8w/6kMhPa+P5oRWRFLEDxfvRzYDyhZ04+CihhskKOp5CFHJUDmb
	 6TxAOEhzxUmd8QpoUSbfZDsFH7nyEhjfG4qSHzIih27PTMiSMqhggkLYsv7wxkg83+jd6
	 Qn6rw8X1FZhDXB8WL6ahN/RUNpQ+eZdHStzvS9S6tPDVjas/M4g9biyMWe8HxJ6TGCY5u
	 NsuK/Fm0L+IXtEcPp9pfRe9IJpCpCj7lnM/clfDaAt2K2tflsblWTm0K3XFA/Bg1Pu7Kz
	 0YmvwJ4KmcW/U4+KERHR3co/PG1rkz+ZXNWuM9/KBlOkGdwN8lAF5g1TEEdm/Pii7dg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798094624;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=FQPjMJZaI5RHNdEGE9N/0tNO5QigfeIIbuJjI8r1G2M=;
	b=ESvPoxgEy0Sq7vjxIe/M0BqXrcJQpp6zH8cXc7G8oSrxsw2wRZVLW9M6+msVSFvkR0P2
	 4xk29wvnfUCrAxF7W2T21SZdVygYF/WQ82jfKNaS4VvJ+uRjs6DzUkAnRr3nLpX3nMlQ2
	 7+DaErC0HzWiupbHY1/qJJJCp8A9/18aohopVZUGl3DguDxZgjkjY9tALRnjOZDHq2aax
	 cve75ciNeMz3Em8yGem9BXoOLM8v2eERUZGX/vak9q4ubaCtMWqLjOyMgfxhFXGQDLIbF
	 rVrdVkSG8AhgkPW3Ko05mjkWPTz3F7t0jIWjat0eu4jYzdlC9AQ5BB5rphWKD3Ev93A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=sdnwohMx;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DFCBCF80088
	for <alsa-devel@alsa-project.org>; Thu, 24 Dec 2026 07:43:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DFCBCF80088
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=sdnwohMx
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BO6hbjN73187508,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798094617; bh=IELx47KnzA7Fl0wXEdG+JAfNLJIuzp6g1ekgXEaHmHU=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=sdnwohMxXVg4ZjPhgDMNNil0qUXYx0z7hK/VxWbZiXCkPqXoIvLoZRQavTsdhqf5p
	 KZIZ3dpyjyNO+rRrG/NHmEU6YYc5pg7mJd/x9In0xK5EVBdBCscawfn7XqzhaJTibY
	 0/6XtTU4v4PnuS5QRyGymMvNR9bdKxnPZ91Itr9gne8iIhvOp8Px+47/tsgcgGKgVK
	 sP3BDOKTS0MWEDAncZ3pLHwqmmPqG6mFcoWUyqbuErcxcAMLOhCVyUHC218Z1BSC6A
	 8DrKS6Fj8gjBqa7r5y9pKvg8hB0uFUZjwp3dMil3fjAvl4azarHCj2dzR8n+NnUyM1
	 P0x1UWg6N3qrw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BO6hbjN73187508
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 24 Dec 2026 14:43:37 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 14:43:38 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 14:43:37 +0800
Received: from sw-server.localdomain (172.24.54.4) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 14:43:37 +0800
From: <jack.yu@realtek.com>
To: <broonie@kernel.org>, <lgirdwood@gmail.com>
CC: <alsa-devel@alsa-project.org>, <lars@metafoo.de>, <flove@realtek.com>,
	<oder_chiou@realtek.com>, <shumingf@realtek.com>, <derek.fang@realtek.com>,
	Jack Yu <jack.yu@realtek.com>
Subject: [PATCH v3] ASoC: rt721-sdca: Add a control to disable impedance
 sensing
Date: Thu, 24 Dec 2026 14:43:35 +0800
Message-ID: <20261224064335.1661367-1-jack.yu@realtek.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
Message-ID-Hash: YJ6QSTIAEDF7NVPU2KUSFNPF3N5DPXYN
X-Message-ID-Hash: YJ6QSTIAEDF7NVPU2KUSFNPF3N5DPXYN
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/YJ6QSTIAEDF7NVPU2KUSFNPF3N5DPXYN/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jack Yu <jack.yu@realtek.com>

HP impedance sensing of RT721_S (BIT(10) of RT721_HP_AMP_2CH_CAL1) is
enabled by the jack initial settings. Add an "Impedance Sensing Disable
Switch" control so that it can be turned off for factory tests. The
default value 0 leaves the hardware untouched.

The setting is kept in the driver and written to the hardware in
rt721_sdca_io_init() on every attach, so it stays in sync whether or
not the device lost its state while detached.

Signed-off-by: Jack Yu <jack.yu@realtek.com>
---
 sound/soc/codecs/rt721-sdca.c | 51 +++++++++++++++++++++++++++++++++--
 sound/soc/codecs/rt721-sdca.h |  1 +
 2 files changed, 50 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/rt721-sdca.c b/sound/soc/codecs/rt721-sdca.c
index 8bca6b553977..6c0f71feb828 100644
--- a/sound/soc/codecs/rt721-sdca.c
+++ b/sound/soc/codecs/rt721-sdca.c
@@ -1054,6 +1054,46 @@ static int rt721_sdca_fu0f_capture_put(struct snd_kcontrol *kcontrol,
 	return changed;
 }
 
+static int rt721_imp_onoff_get(struct snd_kcontrol *kcontrol,
+			       struct snd_ctl_elem_value *ucontrol)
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
+			       struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct rt721_sdca_priv *rt721 = snd_soc_component_get_drvdata(component);
+	bool off = !!ucontrol->value.integer.value[0];
+	int ret;
+
+	if (rt721->imp_off == off)
+		return 0;
+
+	rt721->imp_off = off;
+
+	if (!rt721->hw_init)
+		return 1;
+
+	ret = pm_runtime_resume_and_get(component->dev);
+	if (ret < 0)
+		return ret;
+
+	ret = rt_sdca_index_update_bits(rt721->mbq_regmap, RT721_CAP_PORT_CTRL,
+					RT721_HP_AMP_2CH_CAL1, BIT(10),
+					off ? 0 : BIT(10));
+
+	pm_runtime_put_autosuspend(component->dev);
+
+	return ret < 0 ? ret : 1;
+}
+
 static int rt721_sdca_fu_info(struct snd_kcontrol *kcontrol,
 	struct snd_ctl_elem_info *uinfo)
 {
@@ -1171,6 +1211,8 @@ static const struct snd_kcontrol_new rt721s_sdca_controls[] = {
 		SDW_SDCA_CTL(FUNC_NUM_AMP, RT721_SDCA_ENT_USER_FU06,
 			RT721_SDCA_CTL_FU_VOLUME, CH_R), 0, 0x57, 0,
 		rt721_sdca_set_gain_get, rt721_sdca_set_gain_put, out_vol_tlv_s),
+	SOC_SINGLE_EXT("Impedance Sensing Disable Switch", SND_SOC_NOPM, 0, 1, 0,
+		       rt721_imp_onoff_get, rt721_imp_onoff_put),
 };
 
 static const struct snd_kcontrol_new rt721u_sdca_controls[] = {
@@ -2075,10 +2117,15 @@ int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 
 	rt721_sdca_dmic_preset(rt721);
 	rt721_sdca_amp_preset(rt721);
-	if (rt721->wf_id == RT721_S)
+	if (rt721->wf_id == RT721_S) {
 		rt721_sdca_jack_preset(rt721);
-	else
+
+		rt_sdca_index_update_bits(rt721->mbq_regmap, RT721_CAP_PORT_CTRL,
+					  RT721_HP_AMP_2CH_CAL1, BIT(10),
+					  rt721->imp_off ? 0 : BIT(10));
+	} else {
 		rt721u_sdca_jack_preset(rt721);
+	}
 
 	if (rt721->hs_jack && (!rt721->first_hw_init))
 		rt721_sdca_jack_init(rt721);
diff --git a/sound/soc/codecs/rt721-sdca.h b/sound/soc/codecs/rt721-sdca.h
index 2ae68ce3fde2..6e4946f4f6a5 100644
--- a/sound/soc/codecs/rt721-sdca.h
+++ b/sound/soc/codecs/rt721-sdca.h
@@ -46,6 +46,7 @@ struct  rt721_sdca_priv {
 	bool fu1e_mixer_mute[4];
 	int wf_id;
 	int hw_vid;
+	bool imp_off;
 };
 
 struct rt721_sdca_dmic_kctrl_priv {
-- 
2.56.1

