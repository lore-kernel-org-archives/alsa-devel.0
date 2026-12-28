Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67194606A31F
	for <alsa-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=oBEWzt+f;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVUWSt6P
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 527D0601FC;
	Mon, 28 Dec 2026 15:53:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 527D0601FC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798469603;
	bh=QQPSNNx6jR4Izbx8mrKKRW0u7IYgs2Ttf762Q3VKllY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=oBEWzt+foxwyJz5GH7BTB/abRCfkOCKMhfX65MNERQSlxf5aIRVLhQqXy1RsQUlyg
	 /gW8vtwxZ/A9XPhHKcHypeECG9pkIRQqoQ40+QM0ODcrjfGCx9MQMBUk7LRbIQ0v47
	 gwP/zFaOc+js7UNVDuE+uSMWN7XKC8DZYR4eXXCU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 679DBF805FB; Mon, 28 Dec 2026 15:52:48 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4C724F805FE;
	Mon, 28 Dec 2026 15:52:48 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E8362F80538; Mon, 28 Dec 2026 15:52:42 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798469562;
	b=jwIcYQF4VbwWrNA/8LzrQm1HK+cqQ8eQubsHLdBRRco3knvmveE16zKvUAgRmJtYksN6
	 1NVgVFHeqWnz9VwshS9USCJD07DGDTjX5Osyn27f/raw9oPunBvPatk0UKj/b4KXfYnYR
	 VNTq2p6xq//hfwhMrFhyzd1S0AOAM00VJZtdkxA8Fz5Ux9RNt/IHgotyeLkiu4WKX2yCm
	 OgHwuChI7S2iEHLPQlPZz9k2CYh0daDe05wWVHtvgxXnoO9gfnx8PrUZY7+aR0I981I4t
	 uaV1SykDBSW+NJpdgg1raBHW0h92QlBvGcJsA30Ag6m8nSQ7iOXnzm589Fe8tQg0m1g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798469562;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=QQPSNNx6jR4Izbx8mrKKRW0u7IYgs2Ttf762Q3VKllY=;
	b=h9ogiBqGo3OupCPgVa+QjohWyqFaDwA+nI+wGvG/11vxvkSFxTMx1yAHt5QhUT8ZQH7Y
	 O3lKpHCjNOmEnhVdMhsikQdeRmI9o6y4vFJbrXePlc1JPed8C9IPpvV/kNEhfXWlDs6wF
	 VhyGfc3zHoQsQjqBX0qPsvFMmExpg53kk7tX9fAjwC0Y1oIQKCnGoTgIm2dW5RXX0uuZ/
	 o8u2A1ewJckFVF43fkZS6v7tRnH15Fzpa09UN7RZjUYN7DuCw5vHVlmXmJ/FvFzBS+qgW
	 NAZmpTuqzafENSBkbnS7jPE8Iba3wz7t7GYXBVLmt1PzAlUszaSLtuD4hzPseIXBTKg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=IVUWSt6P;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5FFADF80169
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 15:52:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5FFADF80169
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=IVUWSt6P
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A9A0360574;
	Mon, 28 Dec 2026 14:52:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6E91F000D9;
	Mon, 28 Dec 2026 14:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469558;
	bh=QQPSNNx6jR4Izbx8mrKKRW0u7IYgs2Ttf762Q3VKllY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IVUWSt6PddBd6mgFe5aydGmyle29py38SNYTk5fD6bXe+q1yaJLe1GCgydgCvIfTs
	 Li47MmiC61fkUiSWi9gkJKsAVLeBP2M0VpA6NUcAhd+fy5aibIWpUs4mXIFZEpj7C8
	 USKQ+24yShaVYeD0vpX6E2HfYJ4A7DkyxaZAc/5HZQd+VCIBbC892KYpV5C/1c7w5u
	 r9PFtDKCRc23mUNPTObItLpnG3pvwIk3Cf5vSdD0JUhWdvi77MRPl4R1ZMM0aQUCjt
	 foF25ml23ZjNp40WwzJeyZofyrSZ6g8ISx5WLxXhB5XXabBAGT1vXRw/0XbmqPqUsC
	 Tum6Trahh/RjA==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 644634293FF6; Mon, 28 Dec 2026 14:52:34 +0000 (GMT)
Date: Mon, 28 Dec 2026 14:52:34 +0000
From: Mark Brown <broonie@kernel.org>
To: River Zhou <riverzhou2000@163.com>
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev, srini@kernel.org,
	david.rhodes@cirrus.com, rf@opensource.cirrus.com,
	lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, i@seaslug.moe,
	j@metarealtyinc.ca, gregkh@linuxfoundation.org, arpith99@gmail.com,
	hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/4] ASoC: qcom and codec fixes for SM8250/Y700
Message-ID: <c2402c69-b31b-4c07-ba7c-af0bc60f1956@sirena.org.uk>
References: <river-03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4jZu5NfLCSJNtdwF"
Content-Disposition: inline
In-Reply-To: <river-03-audio-cover-20261228@163.com>
X-Cookie: Phasers locked on target, Captain.
Message-ID-Hash: JXGFGXMQKBVRKY4YQLORXRGER3MB43L4
X-Message-ID-Hash: JXGFGXMQKBVRKY4YQLORXRGER3MB43L4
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/JXGFGXMQKBVRKY4YQLORXRGER3MB43L4/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


--4jZu5NfLCSJNtdwF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 28, 2026 at 08:49:11PM +0800, River Zhou wrote:
> This is a corrected series containing only patches authored by River Zhou.
> The earlier mixed-author series was withdrawn.

This doesn't apply against current code, please check and resend.

--4jZu5NfLCSJNtdwF
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazJ3sgAKCRAv73Ows9A4
iQKQAQDWsUqCFR6uKcUchoBisjhWnes6siSTL+0UQC0ewKeUzwEA/CEPLGXSmB2b
Ak5rRSg5hwFGi2s7JF5N9PW8kjGEzQM=
=6q6A
-----END PGP SIGNATURE-----

--4jZu5NfLCSJNtdwF--
