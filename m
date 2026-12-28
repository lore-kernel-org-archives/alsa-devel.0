Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36388606A31F
	for <alsa-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=XSu3eDes
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 24820601F8;
	Mon, 28 Dec 2026 23:58:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 24820601F8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798498720;
	bh=sW5oN08X0cLws9HaGY4wiN/nT8qvVU37KjtFZQxzCWU=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=XSu3eDesNn2HUcZ8S2iNkfxz5ahsU533HEMH06Y9eHC5t4EVNs7i3DOK9/583jeSX
	 m+NiE7xKyG/Ecc5m3yrS62HZfiep+Ji87TQdpG7bZeVaCQDDdyG4XOtVJPEbiM5Zij
	 do6Z9buu1y2dVy1RNbyOK4ctiApOR0MURNHXeoQs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id ED7C6F805F5; Mon, 28 Dec 2026 23:58:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8EB88F80602;
	Mon, 28 Dec 2026 23:58:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5FC25F80538; Mon, 28 Dec 2026 23:58:00 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798498679;
	b=eHLr+/CML1grjzW15ZXZLKcvM1vPdEDGo0yWmH/yffMlQB6e3FSmhhya30VqupKmRdC4
	 vVr6XE1gT6ddSQ6/3I8A/xYSXC8DFFHqfj+6t+HR7vzkYCBBjV93pgK83g03O0x4Dchhk
	 8iLcOS/DQ2A/R2zAGb3u5JL+mfBMFqeTytfYj/cpynKatScW9EcbF0nWKbUScS1c4nyPl
	 eT75AMLJI2KaBfcjdYxKnRbf4gT/xmdoEbSTKm/mrmTCx2jPGc5EV4/RUBbdmKuaQSBU6
	 uU19qPm5vkm9rovwxO7M0WVtLj0YApMM5nGAU/Tnt2MpZX0uQP4JO6pM0UZ2dmJ0zNw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798498679;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=sW5oN08X0cLws9HaGY4wiN/nT8qvVU37KjtFZQxzCWU=;
	b=CGuebikoeCgmpv+ku7fc2SphMWjFaf8vOCQ+jw9SgcFlMHk0fzbmAjJ7/ELS8WKrqI2a
	 cka/dT1DPejtatSMZKt3kex7HwlcXduFpTmXrkrI4mZtV3Exa1zafqFRpi60cf8axoldJ
	 r1Ya2UeEVcxh+90dS/Cwpg1ZogJKkHWSFrsW0UWzhTjR69mgy+BH3FffXmehfFOFCOSq7
	 ng716h/aOzg52/VfOh04KW2P062as3iZebvA+jCfKalRC+RvgxiRTIk8gr5Yq17YS3VEn
	 NuIxkuUnfKAxe7r5buZhyRzxenmxP2xepFGLFvvEzJufMt1I//c0yE/ZYHTUqw0NT+Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 9596FF8003C
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 23:57:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 9596FF8003C
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f58d04cfb73500-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/981@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/981@alsa-project.org>
Subject: ucm2: Intel/avs: update Atlas PCM device numbers after kernel
 renumbering
Date: Mon, 28 Dec 2026 23:58:00 +0100 (CET)
Message-ID-Hash: HWBROGQ6CVRFEAPKNA3JQMCORC7PZ6VM
X-Message-ID-Hash: HWBROGQ6CVRFEAPKNA3JQMCORC7PZ6VM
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/HWBROGQ6CVRFEAPKNA3JQMCORC7PZ6VM/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #981 was opened from kamihacker:

Kernel commit e3dc0351d7a0 ("ASoC: Intel: avs: Use topology information for endpoint numbers") changed AVS front-end PCM enumeration to derive device numbers from the topology's DAI PCM IDs: devices now enumerate from 0 instead of the previous 1/2-based values. The change was merged upstream and backported to 6.12.y stable in October 2026 (present in 6.12.122), which keeps the original card names.

Profiles referencing the old numbers (hw:${CardId},1 and ,2) can no longer be probed on those kernels: every UCM device fails to open, the HiFi profile loses all supported devices, and the card is left with only the "off" profile - Dummy Output on distros without ACP fallback profile sets (e.g. Debian).

Update the device numbers in the profiles used by Google Pixelbook Go (Atlas): avs_max98373/Google-Atlas-1.0 (speakers), avs_da7219 (headset card) and avs_dmic (digital microphones). Verified on Atlas with Debian trixie, kernel 6.12.122: the HiFi__Speaker sink is created and playback works. The DMIC refs are updated as well, but the internal mic stays non-functional on 6.12.122 for a separate kernel-side reason ("no DMIC ep_blob found"), unrelated to this change.

The same renumbering affects the remaining AVS board profiles (Eve, Soraka, Cave, Chell, ...); this change is deliberately limited to the hardware-verified part - follow-ups for the other boards are welcome.

Link: https://lore.kernel.org/linux-sound/20250407124154.1713039-1-amadeuszx.slawinski@linux.intel.com/

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/981
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/981.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
