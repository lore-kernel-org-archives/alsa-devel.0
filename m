Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAFE606A31F
	for <alsa-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=aj3x5+Fi
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2C40B6020F;
	Tue, 15 Dec 2026 20:37:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2C40B6020F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797363450;
	bh=wzBRSTjh9Z2G+/O4gKRQoOdVi9Z+yBUQ4FRu3xnWuT8=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=aj3x5+FiRUmB8nL/71+6wfTwsBYEgYeTlm4F/70dTqKCErdWizac9R7VY34BhFbNx
	 I1w2todubzc2H3UlArrUMaHo1/I6qRifhmc0zQzh0tTqd70G518kVsBwEG2ZcwTuJC
	 qV38hW6qPul7s33saSXtN+KRKNxm+LMbQuTbk2Mo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A9DE8F806C7; Tue, 15 Dec 2026 20:36:54 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2D617F806C7;
	Tue, 15 Dec 2026 20:36:54 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 728E1F80568; Tue, 15 Dec 2026 20:36:47 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797363406;
	b=qbFp2a/1eroRwIh4FQ4ikVL5YnoIGIk2FjSh222jutnTJPQyLE6xAxOnWP+l0B6sgrAz
	 FrFeR8nSAUFEIdTMPGvq0IG/oTLs3ujUd7GVT2/2Jb1wSJ3tG9+E1S0t1Oo5flcIDqyRh
	 31+qlFZFnjyyP8KqN8GQW2g66HCT6fp6FpA6zr4wq0p6djgLbLmZz0H3hTTxhhsJDRLmL
	 CkRYHWgMXWqBS3o+4//U8QvK2sjrxUwcqSsw/BEtCb+AjW9JSLQKJfHcbDZ2GDmnjr2O2
	 5A7WIbKsz2h79k4XXBV2HMpx6NoWefXPx0YOm51wuopXGq3GkUgE/gmOZJlPHhZno5w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797363406;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=wzBRSTjh9Z2G+/O4gKRQoOdVi9Z+yBUQ4FRu3xnWuT8=;
	b=VJSmo2SMyeXMbg2oVm+4BwMH/Be0oiFd+VYnNuwh/8zSPiS1crhMN/g3HxKIO5UrZTlF
	 XnFTgqklGwYXSf42pPYSIAvFHxbMBWnteKrmsE+gQrrjWK0agCH9lDxFBdtgk3jpXGs0u
	 GHHE5+s4u5L/lMRhHjm2bRl7BKJrgnMpMvwC5A47Y91R1R5q4qqXWLG+QwaZTNiCbGNZV
	 pFLgcZWFyqImntmgDGSQMRF3VNIN8i19C+pW5iJ4d/UyCyQcBAiwAl9pICdYRvO92Q9ej
	 zKHRm07ursNDSgWeesBdad2EL/D+q+xsnbrB5iwGdsMfftz/LSNdIJR75uqeCi4UAXQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id AB6C8F80020
	for <alsa-devel@alsa-project.org>; Tue, 15 Dec 2026 20:36:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz AB6C8F80020
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f1847e844c2d00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/958@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/958@alsa-project.org>
Subject: 
 =?utf-8?q?ucm2=3A_Intel=3A_avs=5Fdmic_-_use_2_channels_on_Atlas_with_MrChromebox_firm=E2=80=A6?=
Date: Tue, 15 Dec 2026 20:36:47 +0100 (CET)
Message-ID-Hash: K2ZT3A2T33ATLLTK3UBKVADBIMPNQ6MD
X-Message-ID-Hash: K2ZT3A2T33ATLLTK3UBKVADBIMPNQ6MD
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/K2ZT3A2T33ATLLTK3UBKVADBIMPNQ6MD/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #958 was opened from timrs2998:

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
Signed-off-by: (the human; on the fork's commit)

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/958
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/958.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
