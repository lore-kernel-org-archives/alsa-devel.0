Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80622606A336
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Rhh9R3YI;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqFYic4H
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 201BE6032F;
	Fri,  4 Dec 2026 17:30:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 201BE6032F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796401827;
	bh=Hz0D/cuZEjKFSOhz7v4lrk55P69h8FLn6nLW5JlOXO8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Rhh9R3YIVUpL2PyrpW5ArEyVmYT4JzsZY9jf5Aix214C0UyHsXR7Sh7SJX4NytJAN
	 FOwLYtm9bZ62FfwLtXxVCjTZz1frMi+QJxeuaY0fZemWCZUXNUvCxAXkCG5iYmfdrM
	 lqJBVSYhTWKcMJ/dxzEZ2kTqe8PPElp2162OyCXs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8CA7AF80602; Fri,  4 Dec 2026 17:29:54 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id EEC6BF805FD;
	Fri,  4 Dec 2026 17:29:53 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D5D33F80580; Fri,  4 Dec 2026 17:29:45 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796401784;
	b=hlaxLC9hSkrcTjpkDVktY/gWT76/fI4mToZJGbI0tYraYi9S5PLzntkpW/tMc4/M7KDI
	 c7VelQ30N6mtHX369K3cm8VCBzoM4ErSXW36vE4vFkurVnDpRSnF6GMGUuXd0qgOjTxq0
	 /9StZAhEtaiRa/RDcSQ2s2UBIf8wKTkg6n6pSiSl37dgF6sbu+bPpR4MyQ0y0ZMZfWXiw
	 u02uZ7bLX8cSY2QHQ6KpEmzgOFvlGBeXSKaB9aQ4mzLw/Kc4Mn0Jhu2Mo2Zd4g6I/Gl1Z
	 lvZaVXlkzaRsaumLhCsacuGn+YJV3/nCQQgBUxV+8py2wxD18Vpl7VfH7VrFzznz2Ig==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796401784;
	h=DKIM-Signature:MIME-Version:Subject:From:To:Date:Message-Id;
	bh=Hz0D/cuZEjKFSOhz7v4lrk55P69h8FLn6nLW5JlOXO8=;
	b=eSnu1FPfdIYnmhB6HqJCzzQeaitbU5Qi9rmoTyk97dVCj7cX+sZ4Ymk8ibq98+kkaOn5
	 VIEsOgHG/91F7JR1QqzSTGzMnZbq9yqiJ+CEp8QlQuV/9moyV6IDuaoHUmhs6spLc8BRn
	 WbRVp00dK0zPHZScxCFLZ2b1BJUCMkUY/uwwL7DTBjt3VtlClx4Nz0+2Sz8EUjvFftBnn
	 YVKrMSnt5xuGLC1M34rJzhDXZ14RYFSrEgpt/6V6hged2hYezQkmZ3zDHYcDTfioYhrB1
	 BYzRWYuewxeBDpLhauaYBQeu7rrjUQQJeAyytNWIFyGPZPumnvkcXsgvjJnfIvp/p2A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=gqFYic4H;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 7F67EF80020
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 17:29:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 7F67EF80020
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=gqFYic4H
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A7A5262CA2;
	Fri,  4 Dec 2026 16:29:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFCE61F00931;
	Fri,  4 Dec 2026 16:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796401780;
	bh=N/19WXGNc8OmuP/WTZGh5GLV74fKTWRJZqNzSdDDgt0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=gqFYic4Hsa491uuB2bDBrM8zBq/qPfzEK8wxHQXWS1USszrUOOoQToSTqHzvAL05Z
	 fuFERfhwE5IMAKC8xJjJetIirDSjeFZvH4ikoXV3psBb866QzBZaqYga5xP18zuYlC
	 x9lrs4Sgl9t/HEqAZZsbDXwJOKVULxZaCT5lkbBDhzEo9shkGU3XAQrhdJBlog1t3a
	 DxN56IbGvj1U4KRkJgs1XsrRlAlfwuBBeznYGPZwwUBApdonSoLCXt5CcYAG1VT++/
	 tdxUXs3rb05ByuCGzy8xySnLmnaT7g8kjaKS4/LAyyYNTHFSEmYwnLt9OwbfiNj0f1
	 IXNejYk0DYaFg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] ASoC: rt1320-sdw: use ACPI SDCA init table on MSI
 MS-2631
From: Mark Brown <broonie@kernel.org>
To: jack.yu@realtek.com
Cc: broonie@kernel.org, lgirdwood@gmail.com, alsa-devel@alsa-project.org,
 lars@metafoo.de, flove@realtek.com, oder_chiou@realtek.com,
 shumingf@realtek.com, derek.fang@realtek.com
In-Reply-To: <20261203071017.3129092-1-jack.yu@realtek.com>
References: <20261203071017.3129092-1-jack.yu@realtek.com>
Date: Fri, 04 Dec 2026 16:29:35 +0000
Message-Id: <179640177573.164407.14021193666479383923.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1652; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Hz0D/cuZEjKFSOhz7v4lrk55P69h8FLn6nLW5JlOXO8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKFXhUcdSjSSZr0vX2GUvzNJ8vsPim0zJ+5KOiy1WX3v
 AdiSXJBHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiITCgjw5XKv+95j99Q1pgX
 aSqzpEBPfynj5H3ZgtlH9tr1tptXxTIy/LjyX1Ut+T3rfH/987c/+lU1m+uULLZWn6i400BPUb+
 bBQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: MWV32BJZ7C2G2KB5LT4INAW6DGHMTUNC
X-Message-ID-Hash: MWV32BJZ7C2G2KB5LT4INAW6DGHMTUNC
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/MWV32BJZ7C2G2KB5LT4INAW6DGHMTUNC/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

j Insert your comments under the relevant lines of code. Lines
# starting with "> " are quoted diff context and lines starting
# with "| " are comments from other reviewers, or your own that were
# already sent; these are not sent. Everything you type is sent
# exactly as written and where you wrote it -- including any trailer
# (Reviewed-by:, etc.) you place inline. The only change made on
# send is to drop quoted diff left below your last comment; quoted
# context you keep above a comment is sent as-is. Trim freely.
# To discard a run of quoted context without deleting it by hand, put
# ">--cut--" alone on a line -- everything quoted above it back to your last
# note is dropped when you send.
#
> On the MSI Stealth 16 AI+ (MS-2631), the RT1320 amplifiers stay
> silent after a cold boot. The generic rt1320_vc_blind_write[] preset
> does not match this board; the BIOS provides a board-specific SDCA
> initial settings.
> Add a DMI quirk to apply the ACPI table instead, with the same PDE23
> sequencing as the generic preset, falling back to it if no table exists.

> @@ -2590,6 +2750,10 @@ static int rt1320_io_init(struct device *dev, struct sdw_slave *slave)
>  		 */
>  		/* update count of parent 'active' children */
>  		pm_runtime_set_active(&slave->dev);
> +		if (rt1320->use_acpi_init_table) {
> +			rt1320_soft_reset(rt1320);
> +			force_preset = true;

It's a bit more complex than this, see 04c3ee0f5d15 (ASoC: rt1320: avoid
re-initialize in advanced mode) for issues around not resetting when we
don't need to - we might have state we can't easily reuse.

-- 
Mark Brown <broonie@kernel.org>
