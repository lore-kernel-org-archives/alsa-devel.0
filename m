Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C6E606A31A
	for <alsa-devel@archiver.kernel.org>; Thu, 24 Dec 2026 13:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=m4Uske8/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiPb2x10
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 43B92601A3;
	Thu, 24 Dec 2026 14:17:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 43B92601A3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798118237;
	bh=eEqR6QV48qFs7KF5KNeCJVh6V3IveTi4LQ+jO0ugK8k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=m4Uske8/e84RCDJFUL3eigPh9T7L38xlfaiW/V7f+pu8ultTwdVEY+tXmYdFwHuGG
	 DE5Qi/SmyK6zuDlshD2ITr12nzFgeSNDN4jf7VwBo9hSBz910hjwAsI/12TcrE89jE
	 YltoFWyuDPkCcQ1z10C8RmKct4r3/iZoN1CQg1Ac=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0CB96F80424; Thu, 24 Dec 2026 14:16:41 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DCF78F80424;
	Thu, 24 Dec 2026 14:16:40 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8D7D8F8055B; Thu, 24 Dec 2026 14:16:34 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798118194;
	b=RCICXwNArLwIh+l/jBwvx5xcfmoJfXgZsYOSVE/BuQSaDhX2l8160l5pjwus7XfMTFfd
	 KmUo88QchOyXD0jemal2/h1e1SjFfrvqOvO8sIxqtL/Jz5bFtuFjcFsXEqTgbW00iTnrg
	 4ch73PcLYSpAYBIBFjRCQTWzkEjojRjNyfkjtb2iYYn7gQ+TrRg+mSZipk0D+cb7x7P17
	 FhhNu5lpA3psZVqMe4dUqUdienUUai9eF+XGefu+cTsaHZ04SjuvPKtYuM5oiAZptP6x+
	 AgBisvXeEYpmQfE3bH5YI9S/f6O4Ih+FvKFAKeN2aNIi9b30WrFALJVTqfCtrQDmKRA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798118194;
	h=DKIM-Signature:MIME-Version:Subject:From:To:Date:Message-Id;
	bh=eEqR6QV48qFs7KF5KNeCJVh6V3IveTi4LQ+jO0ugK8k=;
	b=VCGtXwHDqM3WOnrwwJ6qb9MZm81hlPivicVmrURGzDdqWj2oXjSmISEFxZWnvYE9wQi4
	 NUl1WYTGAeQXtldePr2SMOuggG6iIpatZk+w1C/Lm+EshPYOST2gBaHBVHS2YB/5uVoNG
	 KXLBKjuvk48PORExtW9P2ZkzHoHhQIuJv4JFTyjtHyQZ2sW1tyuoFk/jGh/iYoPkPMOvg
	 8ZdDfRwxleCR/Bkpj8g/AHKHSwaoe0qOTHZNstsLGZf3nb4aawm3FQybI2xOrcNc9nMP8
	 M6HYnfpvD9B7yXUQs2GD6YHsE6w6ss7eCiV1OY2oCpxecE0pAuTdaEJ6FnjTthnU8vw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=eiPb2x10;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id CE062F800D2
	for <alsa-devel@alsa-project.org>; Thu, 24 Dec 2026 14:16:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz CE062F800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=eiPb2x10
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CE50260E32;
	Thu, 24 Dec 2026 13:16:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 546511F000D9;
	Thu, 24 Dec 2026 13:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118184;
	bh=cgeyDxKyVtQx/AUOKRGRrR5f0ukd0AzSuWzDhkmDvzs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=eiPb2x10QRvlMnru5BP6o2bTQlA1dyjMANfQ2gPDMAJ6C4GaisiPDKZBfgACdElRi
	 PXhPB32wuXNVkg8ROzGTEV4u07a7vvjXUIkXffPzaexM8MdE32HzzgyduZOqwMjcPW
	 Lr0tvU2KDVTWz92Hojqmw5AyqTBzbQMkE10jGvaK0xpmd+nJ1OBlhscfjL3U131OEP
	 2wKT07tuBRXGTEIayqQHZloyEMC58EnVEZQyorh7z6gUONubpf1DQc/Qc8mdcgplii
	 RtaAW5z5HcByYDVByPezw6d5FgTwi7H5GUwBHefunse3UuUrCDj1Tq+RoBs8oAuzq2
	 aq/ZSfVGQHA8g==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 0BDE33CD02F7;
	Thu, 24 Dec 2026 13:16:21 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] ASoC: rt766-sdca: wait for the peripheral before
 setting up the SDCA IRQ
From: Mark Brown <broonie@kernel.org>
To: jack.yu@realtek.com
Cc: broonie@kernel.org, lgirdwood@gmail.com, alsa-devel@alsa-project.org,
 lars@metafoo.de, flove@realtek.com, oder_chiou@realtek.com,
 shumingf@realtek.com, derek.fang@realtek.com, Weiyi.Hsieh@mediatek.com,
 Trevor.Wu@mediatek.com
In-Reply-To: <20261222074740.1453974-1-jack.yu@realtek.com>
References: <20261222074740.1453974-1-jack.yu@realtek.com>
Date: Thu, 24 Dec 2026 13:16:19 +0000
Message-Id: <179811817978.962067.14210826221311328293.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1369; i=broonie@kernel.org;
 h=from:subject:message-id; bh=eEqR6QV48qFs7KF5KNeCJVh6V3IveTi4LQ+jO0ugK8k=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1pVWuauw0va8q++H2x08y9wuXvDg4ob9dmn915wa55
 Q1sVdElHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiIWBHDP6X5/xQ3VNVFpL+r
 nbxH+Od295M5Dvzr6qO7dzPr65pfbmVkONF0Ycvv2wIXrs9vjH4xWXirr4KRScVTlglzjPNqlC6
 L8gAA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: YSFX5EOBOAJRGLFW6OWH2TWLWRXQTVUC
X-Message-ID-Hash: YSFX5EOBOAJRGLFW6OWH2TWLWRXQTVUC
X-MailFrom: broonie@kernel.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/YSFX5EOBOAJRGLFW6OWH2TWLWRXQTVUC/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

> On a MediaTek N1X platform with RT766 and RT1320C,
> the sound card intermittently fails to probe when it is
> bound before RT766 has attached.
> 
> Root cause:
> The card can be bound before the peripheral attaches, when the regmap is
> still cache-only, and devm_sdca_irq_allocate() in rt766_sdca_probe()
> then gets -EBUSY reading the volatile SDW_SCP_SDCA_INTMASK1 (0x5c).
> Since -EBUSY is not -EPROBE_DEFER, the whole card fails and is never
> retried.
> 
> Modification:
> rt766_sdca_probe() now calls sdw_slave_wait_for_init() with
> a 5 s timeout before setting up the IRQ chip, and fails with
> -ETIMEDOUT if the peripheral never initializes. If the peripheral has
> already attached, the wait returns immediately and behaviour is
> unchanged.

> +	ret = sdw_slave_wait_for_init(rt766->slave, 5000);

This fixes the immediate issue but I think you have a similar issue if
the CODEC is the last thing the card is waiting fo to probe, in which
case we'll try to instantiate the card from inside the CODEC probe.  It
looks like rt722 handles this case for it's jack, it sets it up from
either the rt722_sdca_jack_init() or rt722_sdca_io_init(), whichever
runs second.  You could do a similar thing here, setting the interupt up
here if the hardware is ready otherwise in rt766_sdca_io_init().

-- 
Mark Brown <broonie@kernel.org>
