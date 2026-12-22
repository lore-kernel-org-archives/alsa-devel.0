Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D36606A686
	for <alsa-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=JsMSIzvL;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Iz7kJbu4
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B012B601FE;
	Tue, 22 Dec 2026 08:48:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B012B601FE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797925719;
	bh=aQWOf34OWvAqHEaOkmd/pskK83/ElW5Y4Mgn8RHAy10=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=JsMSIzvLWdND+ClRZ/90YOaCCTP3bgXFmYk6VtdL5RQFT9OCdSFWp6Xq2dNG35v6A
	 sPe3S+jdZRYVI6TChB7Cdy3ybgMNuwG4B/sUOpJDkAxn+WxXWEItUkZrMRYdkBP+5/
	 BQmdZcwjbUefcg7zD06rbL8TPAgwxb+iZS18CikI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 44415F80616; Tue, 22 Dec 2026 08:48:04 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DE27AF80616;
	Tue, 22 Dec 2026 08:48:03 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 35EE7F804B4; Tue, 22 Dec 2026 08:47:58 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797925676;
	b=DrmExP0sIgcsjs5KsnhVgFXgU9NvEQq1cwEW9s+rBt5dpz4R2RtIU8ZlWcYfdIh8Kvau
	 T62Z8TV7YpbsVZciAc0sS38cIDvUcv1xCsflclClLvP03H9uGaaOah3S0c5bwVcFmS0v5
	 r4B2bcc0qQQKUY+cgFT0+RVoNdkSm/ZSZeYdLrTpM4aiw3R30MM/DPnfePciF8EKhTean
	 VrIKFrsPbSDFn3tRg+jovmIwIbDBbsx9SOfjqLYOOhjAU6yuK8bguDyQy3OTynBdzFLAm
	 nHOXLTfHxl2zC13x1k6Tc2cIQNr5Y3YDORuxxot6ObjKWejjR6cq8DbpoASHzNuyPsQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797925676;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=aQWOf34OWvAqHEaOkmd/pskK83/ElW5Y4Mgn8RHAy10=;
	b=r5ywRmK8gVrpBthLG5p5goUPK2EnI6bVDb2qFTi1Kj4m9z4DMTWwYuagAkkz3x5ZDlLo
	 2+1M6jfWDmfPrn46eRrIBISgS5cPYo2nB4NllPXjiAm44vMt9h00z5n0BDUFtKIbZr/Rl
	 qaw7hTNRah4vshLbyRo6oNMeIA7Im9LiN8Bj9ncRfAJY1kKSKsnWTxlh2rOPschjkLRuW
	 AI7iVgg0H9jKW7nNh2M/G34IpbjpFGu+OO8YajKoVoBxYapf5XXXSd/COFSgi94+tCqq3
	 EXidWeINFmMoiLKdAg2CKKfqrFttsKnsuwKDiQFSvwJ8xwAwB25Pqq5sNX8N6qJgCGA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=Iz7kJbu4;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 7280AF80149
	for <alsa-devel@alsa-project.org>; Tue, 22 Dec 2026 08:47:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 7280AF80149
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=Iz7kJbu4
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BM7lld071513826,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797925667; bh=LUCrU+ueWQRechWjbSqQJ4EuEKufP+a6ZAmIDWzkK8w=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=Iz7kJbu4B8SoXwwd7RDTQO/BFTXV7sW6YKxVdlSrW+RZ7+EgfO8iSmpxon7hVxJ/J
	 OcOLFfDWDCvAlvaXxauBHe5JjjII2TCcoMgUf4RzYWFqKefSvWDSOj7ZWHN1IdBeGs
	 scTRPbkqkeSgo8vKy7nZ+AZCDnpEM2u/fNcXRKj2Y/8YEeasGYd4imWwozpD7wljn+
	 cBOuYv5rhTW6dn2/pLQOam0WqCk/zXeDYCBcqQ49BvXlKomrE3D6u8k+1bIV5blhlS
	 6TkbH7RAWzl41tByKpHq8F4fxk63IkcLi6XKwGlkDMcKWZfhKELL/SWwQXnIk+DfUd
	 nAVTJUnnkg9rQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BM7lld071513826
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 15:47:47 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 15:47:46 +0800
Received: from sw-server.localdomain (172.24.54.4) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 15:47:46 +0800
From: <jack.yu@realtek.com>
To: <broonie@kernel.org>, <lgirdwood@gmail.com>
CC: <alsa-devel@alsa-project.org>, <lars@metafoo.de>, <flove@realtek.com>,
	<oder_chiou@realtek.com>, <shumingf@realtek.com>, <derek.fang@realtek.com>,
	<Weiyi.Hsieh@mediatek.com>, <Trevor.Wu@mediatek.com>, Jack Yu
	<jack.yu@realtek.com>
Subject: [PATCH] ASoC: rt766-sdca: wait for the peripheral before setting up
  the SDCA IRQ
Date: Tue, 22 Dec 2026 15:47:40 +0800
Message-ID: <20261222074740.1453974-1-jack.yu@realtek.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
Message-ID-Hash: FW6HAKP4UXRBDGQV7ECVBPRH77GXG4N2
X-Message-ID-Hash: FW6HAKP4UXRBDGQV7ECVBPRH77GXG4N2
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/FW6HAKP4UXRBDGQV7ECVBPRH77GXG4N2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jack Yu <jack.yu@realtek.com>

On a MediaTek N1X platform with RT766 and RT1320C,
the sound card intermittently fails to probe when it is
bound before RT766 has attached.

Root cause:
The card can be bound before the peripheral attaches, when the regmap is
still cache-only, and devm_sdca_irq_allocate() in rt766_sdca_probe()
then gets -EBUSY reading the volatile SDW_SCP_SDCA_INTMASK1 (0x5c).
Since -EBUSY is not -EPROBE_DEFER, the whole card fails and is never
retried.

Modification:
rt766_sdca_probe() now calls sdw_slave_wait_for_init() with
a 5 s timeout before setting up the IRQ chip, and fails with
-ETIMEDOUT if the peripheral never initializes. If the peripheral has
already attached, the wait returns immediately and behaviour is
unchanged.

Signed-off-by: Jack Yu <jack.yu@realtek.com>
---
 sound/soc/codecs/rt766-sdca.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/soc/codecs/rt766-sdca.c b/sound/soc/codecs/rt766-sdca.c
index 843f7590ef21..1ab9f079386d 100644
--- a/sound/soc/codecs/rt766-sdca.c
+++ b/sound/soc/codecs/rt766-sdca.c
@@ -870,6 +870,12 @@ static int rt766_sdca_probe(struct snd_soc_component *component)
 
 	rt766->component = component;
 
+	ret = sdw_slave_wait_for_init(rt766->slave, 5000);
+	if (ret) {
+		dev_err(dev, "%s: peripheral not initialized: %d\n", __func__, ret);
+		return ret;
+	}
+
 	ret = pm_runtime_resume(component->dev);
 	if (ret < 0 && ret != -EACCES)
 		return ret;
-- 
2.56.1

