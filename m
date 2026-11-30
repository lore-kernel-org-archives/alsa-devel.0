Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614B9606A31C
	for <alsa-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Yt1VOlgs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaekOltM
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9BAAD601F6;
	Mon, 30 Nov 2026 17:21:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9BAAD601F6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796055721;
	bh=fqq6V3ERgJT+QsRuej4NaeLIMVLp+a5xoadoeFB8TII=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Yt1VOlgsWGFwuJu6nJ51G5aCTtIU4cWKQK954eiUen2Np5J2WkDM35kDfvqkIWCa+
	 6kqAo5z/ATISYIFPIBvPHsQmnlhK/l+8SEb+mkVs8wzi+4amXY4E8DYFg0UDM1c+M8
	 Kq0BDauai7S3WzQ0ggD/UYU8e21cy5kLxkHawoG4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 43FA7F805F2; Mon, 30 Nov 2026 17:21:30 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 791D2F805FF;
	Mon, 30 Nov 2026 17:21:30 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 16F00F8026A; Mon, 30 Nov 2026 17:21:23 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796055680;
	b=S774WUsAAbN0sWFi8qxmir27NA8CEeMf0ciwBNqTy+YQdD/P2gtX80g+SldFnRg98qWl
	 2qylspIBOZa7zVhn8ojZNog5BPVMFRH1DkHUMyIFhfniFVZ1iJnhrd/ohynDax2Xqvrgg
	 MvFzJsyCSic3a8d6ZeqkW0mIxQfWSMm4ceRFbkg2I23upk6UsWhILwReGivaeLzL4TsPj
	 RYYJs+0lRKwPySIqmys8ffiW88qR3efjIGm8n1NLqhM/PXj6e53YjT8XsSFggITMeGhfd
	 yTozKt5aO5M+F64dBza80eZLnhX2trhLK8va2peCK5LIwrxA51ic5vjYgta94z15Zrg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796055680;
	h=DKIM-Signature:MIME-Version:Subject:From:To:Date:Message-Id;
	bh=fqq6V3ERgJT+QsRuej4NaeLIMVLp+a5xoadoeFB8TII=;
	b=ZbtWjFrHX7Andxo7GkeD6UQpTtQfEDhYUWWH00wazgqNP6uhtrB0L2XWUI6s9LYzFP+v
	 7/ah96DFMcW2IFNbAfyasa1ZSD+Z1jx2wr2A95OuimJxZqJ+c4iTiz8sVHTNxFZY3ldqF
	 MFK1+Rfy7n2CX5fJSezzchNJs8mgnvRWswjxIxuZVP1HfuddewY4DSl4bcuMR5rgmZRU7
	 gp1W0S4q9tsDpvZREpOFyytyIn4sCM7BLzUC1M3dSODntYGlsptD4e2dfJxeL60Io2TKn
	 HT3x5N4GB/568XMm4c7sRCY7/FagrU+iOOvvgTGW1Bxzo08qCPtfd6e/9vLZbwRjCnA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=QaekOltM;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DAC1AF80152;
	Mon, 30 Nov 2026 17:21:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DAC1AF80152
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=QaekOltM
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7330743CF5;
	Mon, 30 Nov 2026 16:21:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E6EC1F000C1;
	Mon, 30 Nov 2026 16:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055673;
	bh=4fisbcJ2kRnP/Yx2L/K/T3ClSQ7SUIzQOL9RH3kFK8k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QaekOltMn7qbqaj1m1OacUpLw8HgxViueiwzYA+U20LNXJh8BE0IOdkqTefVwWG9M
	 Du/cklyRAwiHW9BFqCsR3Dp1ZUaQtC0XkAns0MR32MryvnqpAffrgq3cHoagJsygRr
	 6eSsAPUuhkCkMr5PDF3m8Lssr2N5QqeZs0c1YS+hjgKbGzcqEhgZUlHA911ESvin2Q
	 XJsxGnLrW++HfxWQsoROTdUFHuQ0DugXjIfDHBiUtuZyR4rMBf3xYb14IMc9MVadWv
	 0S4+8dByqJg8kgJX35V4F7Rw8L48grNjScfeCfyXe2q+LmEjJO+R5q5xLn4cDzc5qx
	 WrQQnNYHNk2bg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/2] ASoC: SOF: amd: acp7x: fix S4 resume with ASP
 carveout firmware loading
From: Mark Brown <broonie@kernel.org>
To: sravisar@amd.com
Cc: broonie@kernel.org, alsa-devel@alsa-project.org, lgirdwood@gmail.com,
 perex@perex.cz, tiwai@suse.com, yung-chuan.liao@linux.intel.com,
 Basavaraj.Hiregoudar@amd.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Richard.Gong@amd.com, Vijendar.Mukunda@amd.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 sound-open-firmware@alsa-project.org
In-Reply-To: <20261130090246.3653208-1-sravisar@amd.com>
References: <20261130090246.3653208-1-sravisar@amd.com>
Date: Mon, 30 Nov 2026 16:21:07 +0000
Message-Id: <179605566796.253439.12897690593012106755.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=849; i=broonie@kernel.org;
 h=from:subject:message-id; bh=fqq6V3ERgJT+QsRuej4NaeLIMVLp+a5xoadoeFB8TII=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5F5WcaY52Mfqrm8hbzBbDeLXtoMmTsOI0d0/O9c/47
 j2eyZ/cUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIk0/Gf4K6XSO+eut/Cjvf/n
 LeZ5eb070vG6+Zbp3wsmct49/aVfZzMjw9N8zyUHN/m6a14Qm+esMnGWfOdK9+myghvMjjEvYnB
 y4wEA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: 2HGEDUXZ3RG7G4GPJXB5DLDKTBOY2KHV
X-Message-ID-Hash: 2HGEDUXZ3RG7G4GPJXB5DLDKTBOY2KHV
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2HGEDUXZ3RG7G4GPJXB5DLDKTBOY2KHV/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

> From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
> 
> On ACP7.B/7.F with signed firmware, the DSP firmware is loaded through
> the ASP carveout in DDR. The carveout loses its contents across S4
> (hibernate), but on resume the loader still SHA-DMAs the image from it,
> so the DSP fails to boot.
> 
> Patch 1 enables ACPI target power states for ACP7.B/7.F so the driver
> can tell S4 apart from S3. It does not change behaviour on its own.
> 
> Patch 2 clears the cached carveout firmware address on S4/S5 resume,
> forcing a full request_firmware() + VALIDATE_IMAGE reload. S0ix/s2idle
> resume keeps the fast path.

I'll apply this but I'm not convinced it does the right thing on
hibernate, we don't notice that the DSP was powered down since the
snapshot is taken before that.

-- 
Mark Brown <broonie@kernel.org>
