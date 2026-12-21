Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090F1606A689
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=C/cvyVn1;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=tE6EppJJ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5841C601FE;
	Mon, 21 Dec 2026 06:41:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5841C601FE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797831721;
	bh=fQ/7fu8ZQrYctZWxqPJJanFyxRn/f/cP92LkEdhVYac=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=C/cvyVn1nQJHmlq54nkUfT50nk+rH/w7ozqZKEJnYOxoZgW3evIvgDRxKwKK37Pbx
	 iHmFzrk3iUJUxCkO2QWfqTUWLgG/gbmZK+dc4N6aNpYEshvi69CKvq9Ag/T5HkKdzg
	 yRxAjszZh6175UpIRMugppjkawi+luUR/JMyFhZM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 63CABF80621; Mon, 21 Dec 2026 06:41:27 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2AD74F80610;
	Mon, 21 Dec 2026 06:41:27 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0472CF8053D; Mon, 21 Dec 2026 06:41:21 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797831676;
	b=j1/uSw/serLYNUcV8p2+/iv91k2/u7IsP+8N+FehSoZqisow3m2TcdRQGkl51Ta6Tzto
	 /f79DkOScjLp2bfz2VkgYrqh/0pYwz2uZAwNTXfrJMS6KyberOO9uYhnlEvc3ENhLEMqj
	 I88/alOGl3WC7DLFagTEWfT7DLFpOEqfYgLuYFv/K8yWPCl9yWT5n0BCw01L1JjQdznsd
	 CBYzuWG067Cnte1PTt+ZRK4ZVy2FdcgQF2jVzuNnz4eCEWWOhNbveO5Imh4CLVO2LT3T7
	 GewIxjKTzvM9HK1venlqB9/MiA3oxSrGFtXbgUxgXUd/ZdazO6KNffVA6ShhLnh2NJA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797831676;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=fQ/7fu8ZQrYctZWxqPJJanFyxRn/f/cP92LkEdhVYac=;
	b=KE//Lr4pFBC68xVsoC7Fa/FJdmbyMUaia9VsR5gUszpGm+rcrEQpAqdX55vSSuWHc8bi
	 xdne4wUZHqLkK3+7qzE5ZC9hVGkaNjaXV1HCp+GaRQvEXqmTfuckCVIej/V0JZ7wJPgDS
	 9H22kkLKM748/wMpnak+MigQXbmxM4EpFi6n0z2jMOmqpKD4kupROzPDRGuiLC2fcvYI1
	 ZzptSqfDZlZjgfUtXUx8wyX7BNYbv44luzObtPDAHn1qZooh9SJM0j7DpnQgD1FLZ6OnW
	 KusqMsCTgyc34e4PHYI0sYxuiK5FqG15ucmz4mhXbGTXUAlySAdsTOAxo+mOtv1q3rQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=tE6EppJJ;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 07BECF80149
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 06:41:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 07BECF80149
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=tE6EppJJ
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BL5fAZl9417739,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797831670; bh=Fi1TwZojYhMjeTTadRld0kWfImoJ4v7dtr3LIglBu6Y=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=tE6EppJJ+QVWug0jQ8ygskBDTBX/VMFvgeBGsaZLUSyh1v3Dxzl0/7mT5usCVM3hz
	 tqQJDlxmCsjabNbNAIKDz6T9a/f2VNAMngRYo1i/YFHfTc6yxUcRJ0XGcoahmvJRr/
	 9jvP5PqB4OKj3W4It+TvsJsDgqmtDuAn7Kpy1jrd9I8WbeiyMmZ25dPQIB2bKLkUIq
	 9xcl6KChln20AmHipzQEyXNSZoHkxLwmCUE0fLrq699Kvmn7czBk8dY2w1Ghxs9btG
	 sm7buxpv1U7qEMOhHvz9H6xD7KmVw1p4BG3cduX3UrAca5dEzxoWlHZtZ5sDjKUi+D
	 jBYxLvm3sBZyQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BL5fAZl9417739
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 21 Dec 2026 13:41:10 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 13:41:10 +0800
Received: from RTKEXHMBS04.realtek.com.tw (10.21.1.54) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 13:41:09 +0800
Received: from sw-server.localdomain (172.24.54.4) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 13:41:09 +0800
From: <jack.yu@realtek.com>
To: <broonie@kernel.org>, <lgirdwood@gmail.com>
CC: <alsa-devel@alsa-project.org>, <lars@metafoo.de>, <flove@realtek.com>,
	<oder_chiou@realtek.com>, <shumingf@realtek.com>, <derek.fang@realtek.com>,
	Jack Yu <jack.yu@realtek.com>
Subject: [PATCH v2] ASoC: rt721-sdca: Add a control to disable impedance
 sensing
Date: Mon, 21 Dec 2026 13:41:07 +0800
Message-ID: <20261221054107.1319836-1-jack.yu@realtek.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
Message-ID-Hash: 2H2MX4ETDI4FEH7VX6ILVRQGK7Z5HVCS
X-Message-ID-Hash: 2H2MX4ETDI4FEH7VX6ILVRQGK7Z5HVCS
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2H2MX4ETDI4FEH7VX6ILVRQGK7Z5HVCS/>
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

The setting is kept in the driver and applied again after
rt721_sdca_jack_preset() re-initializes the jack function, so it is not
lost on re-attach or reset.

Signed-off-by: Jack Yu <jack.yu@realtek.com>
---
 sound/soc/codecs/rt721-sdca.c | 53 +++++++++++++++++++++++++++++++++--
 sound/soc/codecs/rt721-sdca.h |  1 +
 2 files changed, 52 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/rt721-sdca.c b/sound/soc/codecs/rt721-sdca.c
index 8bca6b553977..2b631bdb215f 100644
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
@@ -2075,10 +2117,17 @@ int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 
 	rt721_sdca_dmic_preset(rt721);
 	rt721_sdca_amp_preset(rt721);
-	if (rt721->wf_id == RT721_S)
+	if (rt721->wf_id == RT721_S) {
 		rt721_sdca_jack_preset(rt721);
-	else
+
+		if (rt721->imp_off)
+			rt_sdca_index_update_bits(rt721->mbq_regmap,
+						  RT721_CAP_PORT_CTRL,
+						  RT721_HP_AMP_2CH_CAL1,
+						  BIT(10), 0);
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

