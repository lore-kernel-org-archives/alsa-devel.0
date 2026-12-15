Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC49606A31D
	for <alsa-devel@archiver.kernel.org>; Tue, 15 Dec 2026 05:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=BmU6ftWA
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 613D5601FF;
	Tue, 15 Dec 2026 06:01:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 613D5601FF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797310887;
	bh=rt1VNmGQ/rGIXix2tyPyZtqZa83y+6oTbcsXvnp0MeQ=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=BmU6ftWAghzhtLenV3u+LhvVCB2XWyfOKqbsGb26jD9JwA1YINaCbi87Xl4r+MSBk
	 1NsIqsWWtWeJ8TCF6R34H199LZcGMgnUktE8zxQr5B52ZSuzmeTtv8My1l1o01ziTp
	 J6Ssqv6YPljTFoV3aR2oGu+9Li1jgvjBnUqAs4m4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 11ABBF806C7; Tue, 15 Dec 2026 06:00:51 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DA038F806C2;
	Tue, 15 Dec 2026 06:00:51 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BE772F80568; Tue, 15 Dec 2026 06:00:45 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797310841;
	b=KHhdzvH9cC9uX4ciPdwHPLXjO3hQR1koGVZOao9uS2jn26NlOOWZSMP8SQZBF3U4GZsq
	 y4xpUK6XA9BgokDpkJaWs1HpmMR58hZUrzL2IPH9JIeYF88JLT64kK7ie93uMMNZOe55c
	 Vn95rlZRIt46HM/Pq766om8IVPxb9N1mnCoj3YLUG3eQUMazvPAVVJ8aK8DvXsEz72v/L
	 d++hkxW869kL7H4+pV7+W679aqDJoUNh3yoKstpgwgz3KdHYIrBpQrocvbdMqzqFJ5xJJ
	 gD4QxZfad4FUEVB0U5Epe9ftnF6W/vLC2XcZ1tz3lW57zp2bje9tpzVmk4M4Mq3DFAw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797310841;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=rt1VNmGQ/rGIXix2tyPyZtqZa83y+6oTbcsXvnp0MeQ=;
	b=FRwWlQY07Q84eO8NkpSUS41fRlInZbgUahSZJvfJ+5sUelTxw2LshRSUxtPTwES4Vd2s
	 fE1qEGNWpEoeUNfoK3TCCM0Om94AwhrUV5LcmBamWVzsJcmPPz/vmaulBj7bDmqTraxRb
	 e/QlQTaOOlxEhjCRAg84BqsPaOt6/4PYBfPuKjw136pMx8DTe4Tzfyrarp6sXM1g4uUmU
	 P+rmxu8HZETKxZ2IaLr5jzBUMW1ZACfrWZ+rpRLym/fX/VH1pUrR4G+Gt4XEhJBSFhN0j
	 UPe3+hNpsK4JH4EflLatUMI+okD78SE+pdGcq1ecMq3sFMxz7YxnBCHyb32rigfPFUw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 6E93AF80162
	for <alsa-devel@alsa-project.org>; Tue, 15 Dec 2026 06:00:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6E93AF80162
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f154afb6b3f000-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/862@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/862@alsa-project.org>
Subject: ucm2: MediaTek: add mt8901-sdw for MT8901 SoundWire laptops
Date: Tue, 15 Dec 2026 06:00:45 +0100 (CET)
Message-ID-Hash: SWI2N7KPAZNOINFGY6QFYLTPESN4PLSN
X-Message-ID-Hash: SWI2N7KPAZNOINFGY6QFYLTPESN4PLSN
X-MailFrom: github@alsa-project.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SWI2N7KPAZNOINFGY6QFYLTPESN4PLSN/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #862 was edited from dcemin-nv:

Add UCM profiles for the MediaTek MT8901 SoundWire audio card (card name "mt8901-sdw") as found in the NVIDIA RTX Spark laptops.

The machine driver exports a components string built with the SoundWire codec helpers, for example:

    cfg-amp:4 hs:cs42l43 mic:cs42l43-dmic spk:cs35l56

The card configuration selects a profile per codec topology from it: the jack codec (hs:) picks the Realtek profiles and the Cirrus family, and the amplifier count (cfg-amp:) picks between the Cirrus profiles. Five variants are covered:

- 2x RT1321 on link 0, RT713 on link 1
- 2x RT1320 on link 0, RT712 on link 1
- CS42L43 and 2x CS35L56, all on link 1
- CS42L43 and 4x CS35L56, all on link 1
- 4x CS35L56 on link 0, CS42L43 on link 1

The last two report the same components but have the amplifiers on different links, which changes the routes. For that pair only, the SoundWire device name under /sys/bus/soundwire/devices tells them apart.

Each profile provides Speaker, Headphones, Headset microphone and internal microphone devices on the HiFi verb with the interconnect routes for that topology, and puts a default capture route in the verb so the capture PCM opens at profile probe time.

The kernel side is posted for review:

ASoC (AFE and machine driver): https://lore.kernel.org/linux-sound/20261211100320.55882-1-trevor.wu@mediatek.com/
SoundWire manager: https://lore.kernel.org/linux-sound/20261211092750.47819-1-trevor.wu@mediatek.com/

The routes in each profile were validated with acoustic loopback (speakers, jack and microphones) on each topology where hardware was available.

alsa-info.sh output is available on request.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/862
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/862.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
