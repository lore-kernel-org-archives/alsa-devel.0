Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E00606A31A
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=U16qNYjf
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A5359602E9;
	Tue, 22 Dec 2026 00:55:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A5359602E9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797897321;
	bh=a/F5Sdrx3xAzDqfOVob7ZYIKbIyxAvWFarWzuYHBIL0=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=U16qNYjfeGroqq37C3bCtU0UN8wkMAhMJ0uqlxdG//fo/7zRE2wb/pne3gmOl1aqe
	 qGzLYqn67ZM0YDS9SVAGaCpyrJgEErRoeVBijUTDgtO2nclgLv12CJucyxiooWfFxc
	 xo55T4/7x+/juDxwx/VDvbSWKufmGKwMJwKEEKyM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DE240F80613; Tue, 22 Dec 2026 00:54:47 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 98558F80610;
	Tue, 22 Dec 2026 00:54:47 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0EEB8F804B4; Tue, 22 Dec 2026 00:54:42 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797897281;
	b=bWspp5vntyf72O/txoE/8ESA4mnkLiK9RNRWTZHDdwbvynmNfAuAYOiRXhC7owaxwx7i
	 xaCpfqBxpIz2/VGayHhwmmERXsoJYkWFgemz1NjmjtebRixG7lyyAP8CQIIUycL9k5us3
	 jawq150u26pvlx8aMrAEcTP2AMRoxpvuiliMuod4kfuVhAsnYF10yxvEdeR4CvKlH2W79
	 gVnKEoILfzdFp6dEIYpqKGvvVpdXGOeZ1uWEbzTBDb4i1BF7Z43j/2nrj7+af61QHz15f
	 7s6VHx/5/Hlyzp316WGdQvdj5a44hsgdxADnE8rXe7V5+2/83YNRyDq0ESvVjcJJ8FQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797897281;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=a/F5Sdrx3xAzDqfOVob7ZYIKbIyxAvWFarWzuYHBIL0=;
	b=MQRQaly5kLaY2/vxkrVOiAgkyMr1Ll4zrimN8M+qeudabe7i5tiHEFb05F3hSl7ulR04
	 jq/e1LRrM/uMlHWeTtvf7u3ORKLxaYPHFqlkNVaQEq4HJWKHba2lpr0Iw7VOeueG1tjY+
	 z4MEhraRdNJhD3gObcd8ff1FhzqrP8bZClTjV9F63UszwqhS+h5i5USer+OBA4NElkwU7
	 iX+I+h2AFAytqLvpMKNpkzSa2D5YF81PHShtpHiFOUSJMHzdSNYw9rfZAMHXFg5/18ijb
	 aRj4z+pONz8WGoWKpoe8M2HTedJpM47WUp3mNmvjDKku4RmufNYJ4/Ccsw26QDOEBYw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 50813F8001D
	for <alsa-devel@alsa-project.org>; Tue, 22 Dec 2026 00:54:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 50813F8001D
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f36a0cdb6a9300-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/969@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/969@alsa-project.org>
Subject: ucm2: MediaTek: mt8901-sdw: route the jack to DP2 on the single link
 Cirrus boards
Date: Tue, 22 Dec 2026 00:54:42 +0100 (CET)
Message-ID-Hash: AQ5DURDMIK6FHHOBTBALF7M7M3SHIFCF
X-Message-ID-Hash: AQ5DURDMIK6FHHOBTBALF7M7M3SHIFCF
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/AQ5DURDMIK6FHHOBTBALF7M7M3SHIFCF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #969 was opened from dcemin-nv:

Follow-up to #862, for the two profiles of the boards that have the CS42L43 and the CS35L56 amplifiers on the same SoundWire link (`HiFi-cs42l43-cs35l56x2.conf` and `HiFi-cs42l43-cs35l56x4.conf`).

On these boards the machine driver gives the two playback backends the first host data ports of that link: the jack backend is on DP2 and the amplifier backend on DP3. Both profiles send PDI5 to DP5, as the profiles for the boards with the amplifiers on link 0 do. The jack backend then has no source, the jack PCM fails to open with EINVAL, and PipeWire drops the whole verb.

Changes:

1. Set `PDI5 Demux` to DP2 in both profiles.
2. Rewrite the two file headers, which still described an older layout. This also removes the "not yet verified" note from the four amplifier profile.

The other profiles are not changed.

Testing: on a board with one CS42L43 and four CS35L56 on one link, with the data port allocation of the machine driver that was applied for 7.5, the jack plays on both channels with the route DL1, PDI5, DP2, and the jack PCM does not open with PDI5 on DP5. That check was done by setting the mixer controls by hand on a downstream kernel. The profiles themselves were not run through alsaucm on a kernel that registers the card as mt8901-sdw, because the boards need platform code that is not upstream yet.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/969
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/969.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
