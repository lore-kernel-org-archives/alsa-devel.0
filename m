Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8D0606A32D
	for <alsa-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=GhgTVPfh
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A9F64601BD;
	Mon,  7 Dec 2026 22:30:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A9F64601BD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796679045;
	bh=hu+tBhMoKsqzbki0FytA4IO8fLCXYGv/+e9hbTzkcu8=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=GhgTVPfhJ3QMMKKHES1aYSnPYWeTwjQseMDDJAAPLLuKAHDrqN7CtEJpOCUVGebvs
	 oOTlLhvFOXtoS/LN8nix3aagIM6GScbnimIYZMp/lup7X33iABJqPy0Cni7qtjwdsN
	 FlVFHAqr4AYoRHCobwXzAuwoTFxTxY2KFYwgVYz4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 485BBF805FF; Mon,  7 Dec 2026 22:30:12 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 96EAFF805F7;
	Mon,  7 Dec 2026 22:30:12 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 41ABAF805A8; Mon,  7 Dec 2026 22:30:01 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796678996;
	b=X44suZS3Kfm9bhrNQamXGlhO4aAVV37Fn9xyMmqMeIqdJOONYahcknfZ3wCelUpydtVo
	 wqkC6lU6gh0Nw3irqTZ9qThWmtmvL3+K3uzEX6+8T5suXcAPfH93Kd7sYYLaDg/9wG09X
	 jSK1wI/4kHYHdBRu9eh9Oyj6oztxL4bh+iVi0MlOhzPwhj+dLDSN32Fuuv37wbT9biK7g
	 aFzg7eUVq5PX8brfR4ty7znpNxzvji/pAIpV1aPpUF4OWb0eNGwxefAsaay5LonnxctKt
	 2650EdL4EZcXIrWI84zDya1G8arXCVLdjishvgo0Lrw/vQ0Awv8ajoAmpdhDbt3Q8pw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796678996;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=hu+tBhMoKsqzbki0FytA4IO8fLCXYGv/+e9hbTzkcu8=;
	b=XWap5ec4tpf5xe9foNwZA6RH0LZWyNSoSkkrVWeFnYOWbk+b6sG0fh+QYjWkdziKP7pI
	 FTWu9UtaCE5ei8unNxrNVIK1q9ISbB0XbE36lMUsrDXutjlS1eZzeBEJpNaBokcDfoVC7
	 0GE/nYiY8dk02dyyoao+Ktz9RjHmE/DtWui1GM1HwH6nrERZsZR6f5u0lqeuT1qHzJttZ
	 AZw6MaEw+13ozxntztYvlbV+T2D66XaQEKgvN77M/SPTZqaWtZQn5SVXIKH437eJ9vHcd
	 NEgxfD6DAkBEsgAy6xymwp11kkpUF3RpsJaenbLi0UtDyp+Le6nzF/gwDY/tO0wCTQg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 16F55F80073
	for <alsa-devel@alsa-project.org>; Mon,  7 Dec 2026 22:29:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 16F55F80073
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18ef1606b9aad300-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/546@alsa-project.org>
References: <alsa-project/alsa-lib/pr/546@alsa-project.org>
Subject: conf: USB-Audio: Add Moondrop Chu II DSP to the IEC958 blacklist
Date: Mon,  7 Dec 2026 22:30:01 +0100 (CET)
Message-ID-Hash: XIDWFZJKAUNAYEJZOR3WWJ5F5FL6UHEY
X-Message-ID-Hash: XIDWFZJKAUNAYEJZOR3WWJ5F5FL6UHEY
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/XIDWFZJKAUNAYEJZOR3WWJ5F5FL6UHEY/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtbGliIHB1bGwgcmVxdWVzdCAjNTQ2IHdhcyBvcGVuZWQgZnJvbSBD
YWR5bnVtOgoKVGhlIE1vb25kcm9wIENodSBJSSBEU1AgKEtUTWljcm8sIFVTQiBJRCAzMWIyOjAx
MTMpIGlzIGEgcGFpciBvZgplYXJwaG9uZXMgd2l0aCBhIGJ1aWx0LWluIFVTQiBEQUMgYW5kIG5v
IFMvUERJRiB8IElFQzk1OCBjb25uZWN0b3IuCkl0cyBvbmx5IG91dHB1dCB0ZXJtaW5hbCBpcyBv
ZiB0eXBlIEhlYWRwaG9uZXMgKDB4MDMwMikgYW5kIGl0cyBvbmx5CmlucHV0IHRlcm1pbmFsIGlz
IGEgTWljcm9waG9uZSAoMHgwMjAxKS4gQWRkIGl0IHRvIHRoZSBibGFja2xpc3QgdG8KcHJldmVu
dCBpdCBiZWluZyBvcGVuZWQsIHNvIFB1bHNlQXVkaW8gYW5kIFBpcGVXaXJlIHN0b3Agb2ZmZXJp
bmcgYQoiRGlnaXRhbCBTdGVyZW8gKElFQzk1OCkiIHByb2ZpbGUgZm9yIGl0LgoKVGVzdGVkIHdp
dGggUGlwZVdpcmU6IHdpdGggdGhpcyBlbnRyeSB0aGUgIkRpZ2l0YWwgU3RlcmVvIChJRUM5NTgp
Igpwcm9maWxlIGlzIG5vIGxvbmdlciBvZmZlcmVkLgoKQ28tQXV0aG9yZWQtQnk6IENsYXVkZSBP
cHVzIDUuNSA8bm9yZXBseUBhbnRocm9waWMuY29tPgpTaWduZWQtb2ZmLWJ5OiBDaHJpc3RvZmZl
ciDDlmplbGluZyA8Y2hyaXN0b2ZmZXJAb2plbGluZy5uZXQ+CgpSZXF1ZXN0IFVSTCAgIDogaHR0
cHM6Ly9naXRodWIuY29tL2Fsc2EtcHJvamVjdC9hbHNhLWxpYi9wdWxsLzU0NgpQYXRjaCBVUkwg
ICAgIDogaHR0cHM6Ly9naXRodWIuY29tL2Fsc2EtcHJvamVjdC9hbHNhLWxpYi9wdWxsLzU0Ni5w
YXRjaApSZXBvc2l0b3J5IFVSTDogaHR0cHM6Ly9naXRodWIuY29tL2Fsc2EtcHJvamVjdC9hbHNh
LWxpYgo=
