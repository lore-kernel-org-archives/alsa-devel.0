Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81AF606A6A0
	for <alsa-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=NhKghgYO
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A5BBB601F9;
	Tue, 15 Dec 2026 20:47:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A5BBB601F9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797364048;
	bh=hpIgLbqee0sdUWnxDp6nDQdNxQuoZrEaFGqnzpVHllo=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=NhKghgYOjo9Dt2lNCVvjdf+urvCZx3ngEm5Ka/Moj2/8qF7dmRypdL5tt6XwcOLBT
	 AzWAceiwaZPRSVwpAo6OYeFrG2qbp1kGP8ityyPrTvZjacsBS8Px4TARYG+S/72DTN
	 OniNlGpuuW/gbGCjgUBGJ2agI0YXiUuvaOOc5nvE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 502E2F806C7; Tue, 15 Dec 2026 20:46:56 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id EFB2FF806C1;
	Tue, 15 Dec 2026 20:46:55 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 75E0CF80568; Tue, 15 Dec 2026 20:46:51 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797364007;
	b=YuWQphHTQpIpdy0Fuvo+v9IDOmelTJfLR7xEM1vGlilfbD80XHsXq+9q4lTE5VqAunr5
	 5Twh1Uh38/9UU7vhIFX21DyZCnDrcvUhSN6gWwr6LNVLzv7mUVqj1+x6oHqAANQytNmRt
	 1bO8XFag6qrV5lsz5E5ogWld1Aaa9VqoPBph9HCEMAF7c12RC2uC4yC4m/dgxaXStOaT+
	 x/93ZPmvkXoS3KOHJPnE3BgstffqrfPClrSD7iKei9WG+i5RuTCZsymM02ZkwUibYlokK
	 ZgVZ75U4da4EEE7VCkwjuxoC5q1TUbeAYNQXrC0EqMPJZ7TNIlz66RGqBHJkUpi6fRw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797364007;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=hpIgLbqee0sdUWnxDp6nDQdNxQuoZrEaFGqnzpVHllo=;
	b=owi70tZY5ZUyHUQmkjvs8OjqjHwKNnmBkyOWILRQxYpwrk7EgL2UL4+fh1iyVvZLxAD9
	 yAUSzaTDa6K2xrmoUAfSSdSbjmNFNZrDgspLX8N2Rz9h/WT6ZuDmz8YvmvsgtS+4XS9yZ
	 z508pO9aslLqEFZmDgCStXgjJttrem1aqp8Ac/6EaINeIRCz8TpfNlXJpXbhA2udVe+83
	 eryJZnqWRrGTeTRs/heCP27IASEfY/7BvJIJgswN/1DS0B0Ksxpcjv7+o7AsKx3QS3zvy
	 gwHcStPY5g5U9F+wLxq/ItYI/nwJfOaqMwPIAkQ2e5DizIO7iGaue8DLmcG8Q4GWQvA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 19857F80162
	for <alsa-devel@alsa-project.org>; Tue, 15 Dec 2026 20:46:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 19857F80162
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f1850a36f2de00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/958@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/958@alsa-project.org>
Subject: ucm2: Intel: avs_dmic - use 2 channels on Atlas with MrChromebox
 firmware
Date: Tue, 15 Dec 2026 20:46:51 +0100 (CET)
Message-ID-Hash: EHCXOU4NBY3HFLB3QVRRB5KEVSQWEXOI
X-Message-ID-Hash: EHCXOU4NBY3HFLB3QVRRB5KEVSQWEXOI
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/EHCXOU4NBY3HFLB3QVRRB5KEVSQWEXOI/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #958 was edited from timrs2998:

ucm2: Intel: avs_dmic - use 2 channels on Atlas with MrChromebox firmware

Google-Atlas-1.0 (Pixelbook Go) is linked to DMIC-4ch. That matches
the stock firmware, whose NHLT declares a 4-channel DMIC array [1].
MrChromebox coreboot firmware declares a 2-channel array only [2]:
the PCM then offers 2 channels, the 4-channel HiFi device cannot be
opened, and PipeWire ends up with the card profile "Off" and no
capture source. The same failure is reported in [3].

Add a Google-Atlas-1.0 configuration that selects the channel count
from the DMI BIOS version: 2 channels when it contains
"MrChromebox", 4 channels otherwise (unchanged).

Tested on a Pixelbook Go, MrChromebox-2609.3, kernel 7.3.8 with
snd_soc_avs.obsolete_card_names=1, PipeWire 1.6.12: before, no
source; after, a 2-channel "Digital Microphone" source that records
on both channels.

[1]: https://chromium.googlesource.com/chromiumos/third_party/coreboot/+/fe2dc61b9a585bffa67025893f5c731d143548f0/src/mainboard/google/poppy/variants/atlas/nhlt.c#23
[2]: https://review.coreboot.org/c/coreboot/+/88082
[3]: https://github.com/WeirdTreeThing/chromebook-linux-audio/issues/370

Assisted-by: Claude Code:claude-fable-5-2

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/958
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/958.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
