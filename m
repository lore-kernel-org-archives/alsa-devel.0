Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4D9606A322
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 18:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=mljm5KOQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRKFBKZR
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9B9286030F;
	Thu,  3 Dec 2026 19:27:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9B9286030F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796322479;
	bh=s6bA2eJRUtS6bqpkUoKsBUfgHiWkKTWKXwU+SsptzfY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=mljm5KOQuISEHyswCulBvqpj9FhmKBCt3jwSiB7l8LEVZ3v1ImWmOAerrL3bM/NW4
	 E44Q9M0GRxZabTGTNPULb8mgge31owSVj9qdpb2e7byI47VaCQrfN9U2gDNU7WeNAk
	 xgTY5gxNRpaNXKW7cuGha7xbBabaeifw8O49IHLk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5BFB2F805FB; Thu,  3 Dec 2026 19:27:25 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2D106F805FE;
	Thu,  3 Dec 2026 19:27:25 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 35368F80552; Thu,  3 Dec 2026 19:27:19 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796322437;
	b=pVMANfYCqM1bBpGIOHN/Rl8JkSUD8lNCEn/AXTXrM3e8vdDKYSt5MJMLPxRxuyr7AB9h
	 WZGhEWHLtnUXyZQu+NIhFxPMZuLz++FWWxdYje4qmhUChZP1keRG7wazbWzO/IlsxnyIt
	 jVmdl4e3z2OjdJKrSOppTJerPcnfAA6uva3h8O6oE/RuWxn0GGM+TFFPx/k54bqt9a77u
	 fjSuSfrELyChIZxClrPL2XE3VasP/HgOn43fFWT2ecyBI0q0bP1nDLDvtgU2KUNfZ99mV
	 Ngg4076ORBpENuoUuqE058Bj3NEWlC/523AaYpKBpL1fgd97+iYIqBFIc0LOY7bNIPw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796322437;
	h=DKIM-Signature:Message-ID:From:To:Subject:Date;
	bh=s6bA2eJRUtS6bqpkUoKsBUfgHiWkKTWKXwU+SsptzfY=;
	b=dT4y7rjLhacqUKxdoOZp9ENHB5Sreylic0WY3eRT3fWdScDSgm6XAhS5dRnn7rW1dAcy
	 ZhMrQuHFQ01mquiyh/gLNPuM3mTF8fPR2Jy/My5Al1rrlhWBM7YNFg26vpWSNQ2BhZY3S
	 ku9GbND9Z+IYjxWggUCaSPo3E4fSh2sjgVzVeWpbGcOmZnIWRYtEekh6gYkjg3AVvZeMd
	 h9MYD891Y8dntKHh9qtWba6GCB3Qy1DlTwOmmtDeEDa4dzKpde+tFSnF+s+4FczCCXYbN
	 ZRHQPw2OkI1oCFJz1I16KSzoxhbXP/qzBnD21s/P7d+wlP+7lMhw7lEhilNDoeJF35w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CRKFBKZR;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with UTF8SMTPS id 483B1F8012A
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 19:27:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 483B1F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CRKFBKZR
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 3571E6123D;
	Thu,  3 Dec 2026 18:27:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 613E51F000C1;
	Thu,  3 Dec 2026 18:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322431;
	bh=mKn+qXOsGj0beWcbvIBAJC4DclBeVnARgjIzljlZH/g=;
	h=From:To:Cc:Subject:Date;
	b=CRKFBKZRjWVmLB+y/P6/Ng/UQQHHe/ZF9nbPeYPnaupY5ReaFSc+nVqiOvk/rdOUe
	 oSYXvcixMuMLnmGQ6ZpfXDVLB8xBm9/UsPrHNt6piUJzSZmGFCDLWRpWdlFIulx5P2
	 Wbp5SrQh+t13hvYmQ6RfPxxXPI3gujPdfwBhPO5EY9yji1Gg8p56r1wQykwlMicyWN
	 Ac+UhVftbDRFC91HSTbQz4dhXRk4lnn4GUH58O4TyX8jWe1DHP7iRbluw8UU7ZPr8u
	 VC29R6yILPNQZRtDQrtSBkSw7yyg4U4YlS4u31Tnq+1qtXvN5a/0B3arilCFgQsblR
	 RBBWMK+wtYtoA==
Message-ID: <4ff48ef22592a3820b724886ede3f438@kernel.org>
From: Mark Brown <broonie@kernel.org>
To: Takashi Iwai <tiwai@suse.de>
Cc: Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org,
 alsa-devel@alsa-project.org, Mark Brown <broonie@kernel.org>
Subject: [GIT PULL] ASoC fixes for v7.4-rc5
Date: Thu, 03 Dec 2026 18:26:11 +0000
Message-ID-Hash: O7VSQOFXVWJ7C2YG6BLAG4KU3S3BI7QK
X-Message-ID-Hash: O7VSQOFXVWJ7C2YG6BLAG4KU3S3BI7QK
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/O7VSQOFXVWJ7C2YG6BLAG4KU3S3BI7QK/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>
X-Archived-By: <archiver.kernel.org>

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git tags/asoc-fix-v7.4-rc5

for you to fetch changes up to 390cdd61a94732e60f69b435306898baa17f156e:

  ASoC: nau8822: reprogram PLL after it has been disabled (2026-12-03 10:53:28 +0000)

----------------------------------------------------------------
ASoC: Fixes for v7.4

A few quirks here, including one that fixes regressions on the Arduino
Monza which finds it needs special casing with some recent changes in
the generic card, plus a fix for an issue with PLL reprogramming being
skipped on nau8822 which broke audio when streams were started and
stopped quickly.

----------------------------------------------------------------
Gianfranco Mariotti (2):
      ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
      ASoC: qcom: sc8280xp: move Arduino Monza config out of qcs8275_priv_data

Juan Raul Rodriguez Gil (1):
      ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG

Matheus Barbosa (1):
      ASoC: nau8822: reprogram PLL after it has been disabled

Zhang Heng (1):
      ASoC: amd: yc: Add DMI quirk for Acer Nitro AN515-46

 .../devicetree/bindings/sound/qcom,sm8250.yaml     |  3 ++
 sound/soc/amd/yc/acp6x-mach.c                      | 14 +++++++++
 sound/soc/codecs/nau8822.c                         |  2 ++
 sound/soc/qcom/sc8280xp.c                          | 34 ++++++++++++++++++----
 4 files changed, 47 insertions(+), 6 deletions(-)
