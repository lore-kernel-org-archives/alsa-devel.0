Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E625606A31F
	for <alsa-devel@archiver.kernel.org>; Tue, 29 Dec 2026 06:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=B0uHCuhM
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 464D7601FF;
	Tue, 29 Dec 2026 07:13:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 464D7601FF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798524815;
	bh=2dhNLBvkOXqWRmUmN0L0Qh1Mv8xXovlkTBg+d/KCiuw=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=B0uHCuhMt7sxUcr1H7elWoYOsaMlXR/8SfgO3dUsZQYjDo4WFFzdBfc7LVFbzvSbU
	 E2BhYRHUoXvP8bpfYPPYrOS6dOTxT/245YfD+oFKgd9rVPl4I54tZCQarM/VwkdcTe
	 qth3WpMEiwEREPoOBiqjoCdFNKk6/sn5HTBweLTE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 9174CF805ED; Tue, 29 Dec 2026 07:13:02 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 18CB2F8016D;
	Tue, 29 Dec 2026 07:13:02 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 46FE2F805B5; Tue, 29 Dec 2026 07:12:56 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798524774;
	b=kThbaBKdRnyqQhilFQBGfElrtOvgKJhRoqfkaOP5mIqZiCmYGNJR3MGT3L9WmN2aDmEI
	 MeZP0qAyiRQ/WqJVnN/ZRk5Hdmd/LMi3C3wkFsV0Fn1uJWATZRQMU85/Je92TkPhpp6S/
	 TaeyjOAgxMRIymYB2Z19paM7qSGMv/RUAMH29ONgcaymU2TFsj72r9v6Nl7inx2ZXNV/4
	 1hC3CAl5X6jR5EaOcsf1JgUq8cnyRHZU8ItGT8zGmInhOSxefVd2QV8x5hXm8aVNU28sa
	 TuIXBiPwHrhaYX7jdI1GFZfJfyX8utvFdTYKIDQGAC7jis/dBLXc/fXXYmR3MXLfCsQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798524774;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=2dhNLBvkOXqWRmUmN0L0Qh1Mv8xXovlkTBg+d/KCiuw=;
	b=jNSztetPA3Ilrx2OFLdO5OM17cAo6dtiuYhdxN+cj/w7IypCWXwBiKQXWGlHZRyTh/4U
	 N9lydl/jfZNnyLrSwIywc+JgZZsAfyIriWKsoQ1cNxZnlVOjD+e9T0K9OP1WielPVa0SJ
	 ETMrAuWo4DQuEjRuGbQaAABr+UCzZ8pQHyXvw3D7QtKxTp4HTj5U7dvW1TmJZRw2/4jCg
	 jTnxUPnu2lfXnBq81k5yyaSbXzhQvtssV+mW9Ekb1YzZzNd2ZvUfUWKovXuhShooAMiZ9
	 pgdUmda58YDj0n4oYZ/DNXdoOfe8gfLY6zRXPdjmVXp5XNMw2yRTw2dTIhqoFfpcsqg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id D2702F80169
	for <alsa-devel@alsa-project.org>; Tue, 29 Dec 2026 07:12:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D2702F80169
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub issues - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f5a4c063c02a00-webhooks-bot@alsa-project.org>
In-Reply-To: <18f5a4c063b5d500-webhooks-bot@alsa-project.org>
References: <18f5a4c063b5d500-webhooks-bot@alsa-project.org>
Subject: sof-soundwire: Add UCM configuration for Everest Semi ES9356 (Acer
 Aspire 5 A514-55)
Date: Tue, 29 Dec 2026 07:12:56 +0100 (CET)
Message-ID-Hash: UUFCWY4YX5ZXSS2RF7KE7C33WLPPSTEP
X-Message-ID-Hash: UUFCWY4YX5ZXSS2RF7KE7C33WLPPSTEP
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UUFCWY4YX5ZXSS2RF7KE7C33WLPPSTEP/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf issue #983 was opened from rameshwarTiwari1:

### Description
Intel Lunar Lake laptops equipped with the Everest Semi **ES9356** SoundWire/SDCA codec (`sdw:0:0:04b3:9356:01`, e.g., **Acer Aspire 5 A514-55**) expose the following `CardComponents`:

```text
HDA:80862820,80860101,00100000 cfg-amp:1 iec61937-pcm:7,6,5 hs:es9356 mic:es9356-dmic spk:es9356-spk spk:es9356
```

Currently `ucm2/sof-soundwire/` does not include `es9356.conf`, `es9356-spk.conf`, or `es9356-dmic.conf`, leaving PipeWire without device mappings for the internal DMIC (`hw:0,4`), speakers (`hw:0,2`), headphones (`hw:0,0`), and headset mic (`hw:0,1`).

### Verified Working UCM Device Mappings
- **`es9356-spk.conf` (Speakers):** `PlaybackPCM "hw:${CardId},2"`, `PlaybackSwitch "Speaker Switch"`, `Pre/Post Mixer Speaker Playback Volume`
- **`es9356-dmic.conf` (Internal DMIC):** `CapturePCM "hw:${CardId},4"`
- **`es9356.conf` (Headphones & Headset Mic):** `PlaybackPCM "hw:${CardId},0"` (`Headphone Switch`) and `CapturePCM "hw:${CardId},1"` (`Headset Mic Switch`)

*(Note: On Linux `7.3.0-1008-oem`, `es9356` `SDW_DP0_INT` fails with `-61`, leaving `Headphone Jack` and `Headset Mic Jack` stuck `true` when unplugged, so omitting `JackControl` is currently necessary until the kernel driver quirk is resolved.)*

[alsa-info-acer.txt](https://github.com/user-attachments/files/36954670/alsa-info-acer.txt)

[alsa-info-new.txt](https://github.com/user-attachments/files/36954674/alsa-info-new.txt)

Issue URL     : https://github.com/alsa-project/alsa-ucm-conf/issues/983
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
