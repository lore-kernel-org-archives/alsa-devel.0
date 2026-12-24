Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2F0606A31A
	for <alsa-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=djACERV+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGiU0E5B
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 15858601FF;
	Thu, 24 Dec 2026 22:51:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 15858601FF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798149117;
	bh=R6mDQ8G09BxoEincaD6KuLgRaD1jbcQgRvszX1kD8lQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=djACERV+05+TIPA1hpdeDOS9cyNC22DAzm0mN1ASIafray4uKit4de0KE6oSx6Nc4
	 xNLK33LoPq1f1FdN3pWjyW44enu/qUOIzBP+pYYgjNxbVsxGRuM9VJ2Od3XFuYB4pq
	 6s9J4BwszvNjt8Ez5DBbqEoYTWAG9Pp3v9Tf/erg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A8216F805F2; Thu, 24 Dec 2026 22:51:23 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 37B2DF805FD;
	Thu, 24 Dec 2026 22:51:23 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 15457F8055B; Thu, 24 Dec 2026 22:51:18 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798149077;
	b=pCW02hOscb1TpupLJZbfj/7JVBlpsjE8fSsPq6txHF0oIW536ClFqHUcoWR4HyAw5vUK
	 afloArAxU7Eh0rS562e0ORqGrCSndfrk05rPXRupjZTHNaHeiR6Dcw4pX6jY+HApZQ3LE
	 IZu2smXUrCmO73tYiq7Nh/eRmi7a6ymAJK3+QPsULyxMo9L7bN6aLkpz0JT1mGhbs24Et
	 HG0PT+nekZV+tAyAwOqNtVnGavKkEDOdtzjzv0U58Z0HdndZ3walEFx0flvmHe6yZ4dhT
	 bcANvyC5nDYx2CcTNn7BnsqjDnV7E4kraTTwnvOdTYC+h2Bp4uSibclEQ/K1X5x8xmw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798149077;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=R6mDQ8G09BxoEincaD6KuLgRaD1jbcQgRvszX1kD8lQ=;
	b=Dpb7FiorGAoCuo3VfU+ebrLv9PvZjizNRuIR15cfUFdaH/rVltAAVv5NCByB5NajC65T
	 x3P+wEjxg5UEvxdQdkL/PPXHUUq0OQRIWHgeSiSCBrCOQ4R1Cc/DS7TBipKEK2IeOj0l1
	 4YFQV2uUFvOjBMZLky7rLoO3m1uAJChaRj2jRvyu/HPCEUNuzDzAeOoY3LrHIzIT4yPsL
	 SLcJi+uc9ZB6wge3ny/hUFyBgzntZNuRiuQ1MS9pezJZgOTqhue0GEyT13H1tvRv0T2Qf
	 Us7XMJ32LHzGhdDMMNizZtVBms/iLSkC0RWLOgGBn417JwoZtzBpbreJ5VT8A6Xv2iQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=lGiU0E5B;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 642E6F80185
	for <alsa-devel@alsa-project.org>; Thu, 24 Dec 2026 22:51:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 642E6F80185
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=lGiU0E5B
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E7D0E6125C;
	Thu, 24 Dec 2026 21:51:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949B91F000D9;
	Thu, 24 Dec 2026 21:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798149073;
	bh=NyRXY3A0vbuLuqIinyD9LAogbEq70e5dlj9SbsJJ5pA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lGiU0E5Bfr3eIQFOXhWyOyODlUuEzELibY4s3lPUj4kIZMPBpeaY3Nx2R4PrWzQZm
	 KNpK6Q6O2YPruCherDBqeeoFmyZnAHSVdZfn83HNaPhbHtPAdWY6MOx+dHRyqDOmoE
	 REcT/BKHoZCE9hANOCdcQEETt+XI+CvDNGeTCZ6NLzL9YxXg01javrg9vZXLzZs1cj
	 vFZu7ieF5xyR1g/yd/Z68TwTWTqfBvEyNc5B5oJwBXlFUTgidQ/j2Gp39P780brQVu
	 yst+lDH0EUFSzUYEKJ7qWrXWMHtlwg6r9xpO7u8QGOV1ZgjEIZuTd/CNyKkPehsQlB
	 WOXHHKb/eCAuQ==
From: Sasha Levin <sashal@kernel.org>
To: 
 =?UTF-8?q?=D0=90=D0=BB=D0=B5=D0=BA=D1=81=D0=B5=D0=B9=20=D0=92=D0=BE=D1=80=D0=BE=D0=BD=D0=BE=D0=B2?=
 <alex0plays007@gmail.com>
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	stable@vger.kernel.org,
	Zhang Heng <zhangheng@kylinos.cn>,
	Takashi Iwai <tiwai@suse.de>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Fix quiet speakers on
 HP 250 G6
Date: Thu, 24 Dec 2026 16:51:03 -0500
Message-ID: <2026-12-24-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: 
 <CADv=UDdSxi0YCUSkA0dnF_xQeE3K21GQ_HKPM39t+HygqS6SEg@mail.gmail.com>
References: 
 <CADv=UDdSxi0YCUSkA0dnF_xQeE3K21GQ_HKPM39t+HygqS6SEg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: YSCPMAQWKGYRVVPK3XD7JDKSHJ7CFOMA
X-Message-ID-Hash: YSCPMAQWKGYRVVPK3XD7JDKSHJ7CFOMA
X-MailFrom: sashal@kernel.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/YSCPMAQWKGYRVVPK3XD7JDKSHJ7CFOMA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Wed, Dec 23, 2026 at 10:15:20PM +0200, Алексей Воронов wrote:
> 2) With .chained = true, .chain_id = ALC269_FIXUP_HP_MUTE_LED_MIC1:
>    - speakers: fixed, same coefficients;
>    - mute LED: works again, follows Master mute and zero volume.
>
> So please take the chained version for stable:

Thanks for testing this.

We can't carry something in stable that isn't upstream, so I'll drop
this one for now. Please send the chained fix to Takashi with a Fixes:
tag and Cc: stable, and we'll pick up both once it lands.

-- 
Thanks,
Sasha
