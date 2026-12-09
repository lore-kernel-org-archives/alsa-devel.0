Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20422606A31D
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 04:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=UbPejyfh
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id E5F1D601F4;
	Wed,  9 Dec 2026 05:50:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz E5F1D601F4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796791838;
	bh=Ka1hwBEFVEbI0KJNcAsRpfLn+rU9lkAcLP2+xaMdeFQ=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=UbPejyfhI+TaCzhefHrNu++vDl5IGxsrpaxEB8lyjDMSuoT4qrW+Ls0UXv6vYIrYB
	 nxu4pQdz14bPD31AFsHOMtyORpE/17J/8GVXjisdm1EXa+PAeK0jeIDdJX9j77YK6X
	 D7pfFqPBrNIO88L7l8Zt3Mhvy/EFJo8VJOKgAKBk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 95E13F805FA; Wed,  9 Dec 2026 05:50:04 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id D8356F805F9;
	Wed,  9 Dec 2026 05:50:03 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id ADA53F80518; Wed,  9 Dec 2026 05:49:55 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796791794;
	b=GcvpmwTJazB/rRWv/f4IiAENL61sBw74mq00WCHLxNg3r9u8FnRPlCmI43Ha28H6Uplh
	 wuvGXJBskz227xroTmXUNeYm+crcWalOxVCfApQqa3Duz8LGVBEn0KWI5ehd9yYN+iPW3
	 o3PY70gLofMKzg19dqbsSRwJdCLSF+MvDSDKdCIas+ptl1ESdkdaMXKFmvIMIUd24hI+Y
	 FG2r1c7EwCOITTWUV6+Zh2twkrbHmYjEC+D3JNQ1Kmwzi6eLezAru/bnzO/xTUO2NTCQ9
	 3TJwikKrHnCS71L85P9zRjrLw/1t1JKxkndSWdUEV3mO/qBo1YP/B0oCRYHYlcxYisA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796791794;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=Ka1hwBEFVEbI0KJNcAsRpfLn+rU9lkAcLP2+xaMdeFQ=;
	b=Ns+eR/lqccHUsXtXddFM7o2rR8fbQ7E0bThfATwk4Hv8VwnAmVfuAqTTLaOOG+3q2E69
	 pIM8em5Uwm99E/PYVwbnfOvF0rB5gPaujuSzC8jmJu+WHjLYAU776S+OOnlmN4aNhjuPx
	 m+FHVQVIyphhux9PbvJb+Ot13IMcPkB8XWBzvQ/+A15GLPZwKhvFoiftVih1QyQjOCSU1
	 3s/avvZoazjv1bVjfmDNfcjabbRYFAbFVHJ+Yo3lKqBDM2mqhCS+oUZLPYo6yc0bbA9I+
	 9IMCQyXaSPvYcRjnpf489woxLGAAKB1ME7eY2c6SAtafFCa8SXXdwdl762Iu7N6U9YA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 5B045F80301
	for <alsa-devel@alsa-project.org>; Wed,  9 Dec 2026 05:49:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5B045F80301
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub issues - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18ef7c9d652d2800-webhooks-bot@alsa-project.org>
In-Reply-To: <18ef7c9d64ffc300-webhooks-bot@alsa-project.org>
References: <18ef7c9d64ffc300-webhooks-bot@alsa-project.org>
Subject: sof-soundwire/rt1320.conf: wrong RX Channel Select for MSI Prestige
 14/16 Flip AI+ and 16 AI+ (two rt1320 amps on one SoundWire link)
Date: Wed,  9 Dec 2026 05:49:55 +0100 (CET)
Message-ID-Hash: 6KP6NLKOWFXCZ7VZZT2CZTMO6AU6V2UK
X-Message-ID-Hash: 6KP6NLKOWFXCZ7VZZT2CZTMO6AU6V2UK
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/6KP6NLKOWFXCZ7VZZT2CZTMO6AU6V2UK/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf issue #948 was opened from rbrosz:

On the MSI Prestige 16 AI+ C3MTG (Panther Lake), L/R sound channels are not separated properly.  Both left and right come out both speakers.  Instead the 'left' channel seems to control a pair of woofers, and the 'right' channel a pair of tweeters.  

**Hardware**

Laptop: MSI Prestige 16 AI+ C3MTG (REV:1.0), card long name Micro_StarInternationalCo.Ltd.-Prestige16AIC3MTG-REV1.0-MS_2622
BIOS: E2622IMS.11B (10/02/2026)
Same SoundWire layout as the Prestige 14 Flip AI+ in thesofproject/sof#11460 (and the 14/16 Flip AI+ in thesofproject/linux#5822 / sof#10948): rt713 on link 3, two rt1320 (0x1320) on link 2
Card components: 'HDA:80862822,80860101,00100000  cfg-amp:2 iec61937-pcm:7,6,5 spk:rt1320 hs:rt713-sdca mic:rt713'


**Software**

CachyOS, kernel 7.3.8-1-cachyos
alsa-ucm-conf 1.2.16.1-1, sof-firmware 2026.09.2-1, SOF firmware 2.15.0.1
dmesg: "No SoundWire machine driver found for the ACPI-reported configuration", fallback to function topologies, sof-sdca-1amp-id2.tplg for the speaker. (Intel has said this fallback is expected in sof#11460.)

**Findings**

1. amixer -c 0 contents shows rt1320-1 RX Channel Select and rt1320-2 RX Channel Select, with the defaults L,L and R,R after boot.
2. Toggling rt1320-1 OT23 L/R Switch turns off the left and right woofers; rt1320-2 OT23 L/R Switch appears to control the left and right tweeters. So each amp drives a speaker pair, and the amps are not left/right.
3. With L,L / R,R, the left-channel test plays on both woofers (full range) and the right-channel test on both tweeters (thin). 
4. Setting both amps to item 0 (L,R) with amixer -c 0 cset numid=3 0 and numid=13 0 gives correct, full, separated stereo. This matches the advice a Realtek developer gave on thesofproject/sof#11460.
5. The setting doesn't survive a reboot or a WirePlumber restart, even with alsactl store (the stored state has L,R). rt1320.conf re-applies Sel "L,L" / Sel "R,R" in its EnableSequence when the speaker device activates.
6. Patching the two lines in rt1320.conf to Sel "L,R" fixes it permanently, including after reboot:

>  Macro.num1.rt1320spk { ForAmps "1" Amp 1 Sel "L,R" }
>  Macro.num2.rt1320spk { ForAmps "2" Amp 1 Sel "L,R" }   # was "L,L"
>  Macro.num3.rt1320spk { ForAmps "2" Amp 2 Sel "L,R" }   # was "R,R"

**Question / proposed fix**

The two-amp default probably shouldn't change globally, since other two-amp laptops (one amp per side) presumably need L,L / R,R. Is there a preferred way to scope this to these MSI models, for example a DMI-based condition, or detection that both rt1320 amps sit on the same link? I'm happy to test a patch or prepare one if you point me to the right mechanism.

[alsa-info.txt](https://github.com/user-attachments/files/36076281/alsa-info.txt)

Issue URL     : https://github.com/alsa-project/alsa-ucm-conf/issues/948
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
