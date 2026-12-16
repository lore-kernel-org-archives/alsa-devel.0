Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D920606A327
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=cq+VEU+n;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=mv04WYzF
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5B0A76020F;
	Wed, 16 Dec 2026 08:49:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5B0A76020F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797407352;
	bh=ObU2rGFV/85UE+BwfkSCM8nvF3lFYw75X0d8tBwa5D0=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=cq+VEU+nokS/++6zUrztafw11zv9xKhVk7iWiJbiXIcYG2tLC3sPymfKwem+lLJj2
	 jRgOmXaKzCML+55T6nOKErQLswfwU3dws+fyPWxkmUL4cF/53R19lMlXqh+6bkrOVr
	 hMkzFYTqWV+GpHDbcB1HYVh1dUUyaQCFMJYXthgw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D45D2F806C2; Wed, 16 Dec 2026 08:48:39 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id ED047F806C7;
	Wed, 16 Dec 2026 08:48:38 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8424DF804B2; Wed, 16 Dec 2026 08:48:34 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797407313;
	b=N0tpkVeTWEQRDA1kZh3mCYkPK8iuMkH1eIzP3C5rM8Kma23Zj1AFKhhpzDoPTzLcAn4J
	 MIizZAR/7IG/IsSsp2qLnsX/xoA+oRXADyWh6gOLlz3+WuzFvyTLSPSGNpjoWY6wQI/3Q
	 HpM6IOy9ZqJA1KqnQ09/u4u1sJ4WZVIgPx3yhLnGuzAyJMME/p9uPtreHifTfdrEYQPT3
	 IE7CRFre44re33QuxhAqBCWDbuCKYD8UjSVb4A2O+N8CHl5vQiqlVjj3rex2qyUZoIsM+
	 335qw2EsCIFagLsFejqW6rxpOBJkCEIfPozKPnwDHw7qf9X82kMwwjlpu6iS1kQGXQg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797407313;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ObU2rGFV/85UE+BwfkSCM8nvF3lFYw75X0d8tBwa5D0=;
	b=FihktU7y3TCM4zCYHlnvRGitL7KBX3YVQNhvFmMB/zMHL9s20AK88aMG/zFz3Coceg9H
	 Lq4EVv2EnG19k1ukhQBNmjp7rxZIeUSAUheiEtzTE1O94uG9poDIA3W7Y03amcOudljkR
	 B3p+ry40vmbLBltCULTKkc94fDw21eu1oYBk1F8hQaw50RexVtlBuEbNRuHmZEj0LZWjU
	 uuGeYg2GgmYJ68NvB4bH9VTpqaDPTj7VAazkIpm9InXFQjzLqximABAh1T2I98AuIgILX
	 iUyXl73iwnPQrKcVv+RpQhjVe47cRO3Dd4Ep7k+aiA6bNeQj+KJJLukRCpvSjnaTqlw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=mv04WYzF;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id F2DD8F8001F
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:48:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz F2DD8F8001F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=mv04WYzF
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BG7mL2J1580976,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797407301; bh=tWPi5slYDPvxw15ZAmu/rPnepdUUlKlLM6iYBkDjey8=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=mv04WYzFL/sgKSQTy5nhFS16JNDutSS8UjIbn1psYwmUuIgAkR30Odaj/SQQFGJ7O
	 4j92BLOI37oOmOqMOAvApJsHzQS29+miQHunktMxF3xz9qDSJHQCJxxXTv3z+gWDOu
	 GvxeZiiA0aNpW12cM63qux9L1mQnGz1l8Mkshn5I9Umy7Qtl/XHIJXdxJnAXmCsLSP
	 4DJUGWrGtOSvAMQGBILMSMJirPTJDognQw0Wnu6LfB7RYOLl7N7wZXMnnMjZPiuZQZ
	 mdP1+jYoZt8l36zErULhAvgguVlQOb31mS4P0stpx7nuAkRSt6+7QVxHKtsLwYKYR9
	 O5/xBnxH8VQQw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BG7mL2J1580976
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 16 Dec 2026 15:48:21 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 15:48:22 +0800
Received: from sw-server.localdomain (172.24.54.4) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 15:48:22 +0800
From: <jack.yu@realtek.com>
To: <broonie@kernel.org>, <lgirdwood@gmail.com>
CC: <alsa-devel@alsa-project.org>, <lars@metafoo.de>, <flove@realtek.com>,
	<oder_chiou@realtek.com>, <shumingf@realtek.com>, <derek.fang@realtek.com>,
	Jack Yu <jack.yu@realtek.com>
Subject: [PATCH v2] ASoC: rt721-sdca: Disable HP impedance sense on shutdown
 to  fix pop
Date: Wed, 16 Dec 2026 15:48:20 +0800
Message-ID: <20261216074820.784511-1-jack.yu@realtek.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
Message-ID-Hash: PUHNBIZO5VABTQRY2IT3XTSIZS7B3AAD
X-Message-ID-Hash: PUHNBIZO5VABTQRY2IT3XTSIZS7B3AAD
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/PUHNBIZO5VABTQRY2IT3XTSIZS7B3AAD/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jack Yu <jack.yu@realtek.com>

A random pop sound can be heard during boot. Avoid it by disabling HP
impedance sense (BIT(10) of RT721_HP_AMP_2CH_CAL1) on shutdown for
RT721_S. The bit is enabled again by the initial settings at the proper
time.

Signed-off-by: Jack Yu <jack.yu@realtek.com>
---
 sound/soc/codecs/rt721-sdca-sdw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/sound/soc/codecs/rt721-sdca-sdw.c b/sound/soc/codecs/rt721-sdca-sdw.c
index 9e2bfb408805..ee29f57272e3 100644
--- a/sound/soc/codecs/rt721-sdca-sdw.c
+++ b/sound/soc/codecs/rt721-sdca-sdw.c
@@ -488,6 +488,22 @@ static void rt721_sdca_sdw_remove(struct sdw_slave *slave)
 	mutex_destroy(&rt721->disable_irq_lock);
 }
 
+static void rt721_sdca_sdw_shutdown(struct sdw_slave *slave)
+{
+	struct rt721_sdca_priv *rt721 = dev_get_drvdata(&slave->dev);
+
+	if (!rt721 || !rt721->hw_init || rt721->wf_id != RT721_S)
+		return;
+
+	if (pm_runtime_resume_and_get(&slave->dev) < 0)
+		return;
+
+	rt_sdca_index_update_bits(rt721->mbq_regmap, RT721_CAP_PORT_CTRL,
+				  RT721_HP_AMP_2CH_CAL1, BIT(10), 0);
+
+	pm_runtime_put_autosuspend(&slave->dev);
+}
+
 static const struct sdw_device_id rt721_sdca_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x721, 0x3, 0x1, 0),
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x718, 0x3, 0x1, 0),
@@ -601,6 +617,7 @@ static struct sdw_driver rt721_sdca_sdw_driver = {
 	},
 	.probe = rt721_sdca_sdw_probe,
 	.remove = rt721_sdca_sdw_remove,
+	.shutdown = rt721_sdca_sdw_shutdown,
 	.ops = &rt721_sdca_slave_ops,
 	.id_table = rt721_sdca_id,
 };
-- 
2.56.1

