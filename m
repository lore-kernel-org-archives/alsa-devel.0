Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15238606A32D
	for <alsa-devel@archiver.kernel.org>; Tue,  8 Dec 2026 23:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ZN9W9eyb
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id CB0336017C;
	Wed,  9 Dec 2026 00:50:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz CB0336017C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796773818;
	bh=GX9sKGmodK0YVirtTXcUU5CyxFnf+6/U6OJ8/bTRM98=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=ZN9W9eybYVZAoyTGtxRW6YGomrBDqLwfVfCa2xLCdI30eF/LVg5Xb/uJbaS8nRR+y
	 YW4tRw6rQtCj8JXhbG5ASyeZCtUT9oTwmN/bUF9Ocuw8B3bIXBTrRdLaz1b8Jnktch
	 Hn22rhZsQ6pnH0Mj5PQZHX/8mtgrMfQftqtrpfTM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8F428F805F3; Wed,  9 Dec 2026 00:49:44 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5E648F805F7;
	Wed,  9 Dec 2026 00:49:44 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E0B28F80518; Wed,  9 Dec 2026 00:49:35 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796773769;
	b=IYWJwaoNNVQk7qMrvjqIcIKM33jygQN86Z+yvXVGXsTXP/A7FtQv4oIvoFwN+XM0pfhO
	 WCalatXbrN0KspmpBJNbV00zTyhn7sazZ3o8jEsaCOi9k3+3Fxy/U9pB9jnc8A05kBw18
	 g/oab0TE7CgkQm56mHvrR7fbZ+4BQ+fiyKXNTxjcIkMvFedMuoaxWoHOpJcyiSam471Z+
	 GnatxwgTYR5utKV4tvWHYEK4GYjKb9S3J85fj+V2SoHk0iVmX9t/Q1tf88jVuXCr2JQZZ
	 VyAl681oETPTEM9j3osNX39AOeMn0lkmFWnGLmWMQ5OHVyaexEWbNm34rICrDkmuflg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796773769;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=GX9sKGmodK0YVirtTXcUU5CyxFnf+6/U6OJ8/bTRM98=;
	b=lMwxky9A71H9FKr9r3S+R/3PZAbgELZJ/oxRDX1OWSFvyfO7CzLg6yKYBZnVYYCGgWZI
	 prRIKJLROqaEiRQ0Foqli4ghrZA2J3CQVrs1ye9tfleiYatIquTYnePtmYTu/ljc9b5zo
	 V0XHScpAhw4LlrXfJT7hxJEddq1NRODEN5hdd9oKsB94keGqq0C4Wj9TCztTjs15pPYgQ
	 RlIY7hHkM2Jgq5wmiKLoVNvk9O7Pznt89F775CL6rT7JNkYXbzbSSJmW6amFq6+7UNE1W
	 LmrVoU3cSk/XPn4aRWszEESgT1kCU6RXFyOrof8NEzmpdOIYUc1fjsx8mN5zIvr8tow==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 2A5B6F80301
	for <alsa-devel@alsa-project.org>; Wed,  9 Dec 2026 00:49:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2A5B6F80301
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18ef6c384ae89600-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/947@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/947@alsa-project.org>
Subject: ucm2: USB-Audio: add ASUS ROG Zenith II configuration
Date: Wed,  9 Dec 2026 00:49:35 +0100 (CET)
Message-ID-Hash: CKM4SV7ULKXQULKYPTUL2RKHHHJOX4OC
X-Message-ID-Hash: CKM4SV7ULKXQULKYPTUL2RKHHHJOX4OC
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CKM4SV7ULKXQULKYPTUL2RKHHHJOX4OC/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #947 was opened from Masorian06:

Adds a profile for the ASUS ROG Zenith II onboard audio: `0b05:1916` (rear analog, S/PDIF, inputs) with the front headphone device `0b05:1915` linked to it, following the Gigabyte Aorus Master profile. This is the UCM route asked for in alsa-project/alsa-lib#533. #197 is an earlier attempt for the same board.

Setup: ROG Zenith II Extreme Alpha, Ubuntu 26.04.1, kernel 7.0.0-48, alsa-lib 1.2.15.3, PipeWire 1.6.2, WirePlumber 0.5.13. Profile loaded from this branch with `ALSA_CONFIG_UCM2`.

Without the profile the S/PDIF sink opens PCM 0 (analog) and optical is silent. With it, each node opens (from `/proc/asound/*/pcm*/sub0/hw_params`):

```
S/PDIF Out        -> Audio/pcm1p
Speakers          -> Audio/pcm0p
Front Headphones  -> Headphone/pcm0p
Line In           -> Audio/pcm0c
Microphone        -> Audio/pcm1c
Front Microphone  -> Audio/pcm2c
```

Checked on the board:
- By ear: Speakers, S/PDIF and front headphones.
- Recording: each input was recorded with headphones used as a microphone. The level rises from the idle noise floor to -46 dBFS rms on Line In, -45 dBFS on Microphone and -13 dBFS on Front Microphone.
- Jacks: plugging and unplugging changes the jack control and the port availability for the speaker, front headphone, line, microphone and front microphone jacks.
- Mixer: volume and mute set in PipeWire reach `Speaker`, the `IEC958` switch and the `Line` / `Mic` / `Front Mic` capture controls.
- `alsaucm dump text` and ucm-validator2 report no errors.

Left out on purpose:
- `IEC958 Jack`: it reads `on` with and without an optical cable.
- `hw:Audio,3`: another alternate setting of the S/PDIF interface.
- 5.1 / 7.1: with `PlaybackChannels 6` or `8` on the hw PCM, PipeWire uses FL FR RL RR FC LFE, while the kernel chmap for this PCM is FL FR FC LFE RL RR (#197 reported swapped channels). I have no surround speakers to confirm by ear. Explicit `PlaybackChannelPos` values give the kernel order in PipeWire. I can add either form if you want it.

alsa-info: https://gist.github.com/Masorian06/66cf1ea23933eff6fb3aefebb3f1450a

Disclosure: an AI assistant helped write the profile and run the automated checks. I did the listening and plug tests myself on my own board and reviewed the result.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/947
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/947.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
