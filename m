Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADE0606A322
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=hQ6t4La+;
	dkim=permerror header.d=proton.me header.i=@proton.me header.a=rsa-sha1 header.s=protonmail2 header.b=NW8l7fiz
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2B430602C0;
	Wed,  2 Dec 2026 11:32:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2B430602C0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207587;
	bh=CMEf+36WoM/DgFOwRlUE2NCoM9sdlsXpG2HnGEfaA2Q=;
	h=Date:To:From:Subject:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=hQ6t4La+YIVICewEvKhXdQKHhWJJaWBzscavguczwU1FixmF0anD/3eBKshCVAq/Y
	 fQx/zl/0tLQM/J9MirXuAd5bpYvmA1kultx+c7M6NKTMV7fGqRhb0n27ht7ggmrdr+
	 HgDbbnTlg2HkpSayaiZ+gwHbDyQmwaLIF3tRULbw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8D9FAF806C6; Wed,  2 Dec 2026 11:31:19 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id B0606F806C7;
	Wed,  2 Dec 2026 11:31:18 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BEF49F80568; Wed, 25 Nov 2026 19:20:50 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=109.224.244.24
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795630848;
	b=cU9ukEuUTLDeoEditlv2VY3qlSzKp9vZZ8GEKAszvlPrFOnWjBh3ZMwMZf0iUyQH9Gsr
	 OBhngMuBtGErBi/IgE0qxWU6u6fqK6AkML0sedLUDLHHIsvk95gmsCnOfeeixSOnxrD3S
	 U4PBboOiRxaC5eX2h6DcXd67NGphc2/G/r3UtzYdxxYc2I+JQlw/3SFZ9f0rpM4dCITJq
	 K4xII/cJe7RLSV7OlIGXQsnGvr8sK8N6NygHXJbI/jdk32DkD4g16YhdHlHRVLESS8WRV
	 0Jteb3xebro4yvVhYtRlCt/JMOhmc8w4JfhCuiraNHU1VimLTnUXZGHlAQl4N9aSYSA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795630848;
	h=DKIM-Signature:Date:To:From:Subject:Message-ID:MIME-Version;
	bh=HLMKd4e7tUN1BI/5i59NiQ3iisAEYVyaq6Mgpiu3xe8=;
	b=Q8LhvCtXo87UEYWot3ZgjMbkHLchnuY4jjoTrST1ig4SeQe3kOlVMDkjfgsGfpUy+x6a
	 HvWurlqkRPTzgjjxww8GgoNvYSOYfyv5DpNOD43hNmYO5Njw+Ecd/t+W3HRqRZLvDBhaF
	 P7TRpeY7pau6irfTC2JFnndjLx2k0V/a8ftzUrwwp0HoGMbtXHpGxLprAc00aA+4Ce1Sc
	 pJT0YKE9MqQJFHiMSlh9YbBeYBi5BlA5NnqbomYqmj0g0gBbuntuKw9kEcbrFqHzmc6bA
	 613FUL5RpB4tW9afzKjn1k+whMQJU3TGL86miyYFIMGFeQdwPATObfq3C0qKSbkUA7w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256
 header.s=protonmail2 header.b=NW8l7fiz;
	arc=none smtp.remote-ip=109.224.244.24
Received: from mail-24424.protonmail.ch (mail-24424.protonmail.ch
 [109.224.244.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 2BADCF8027B
	for <alsa-devel@alsa-project.org>; Wed, 25 Nov 2026 19:20:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2BADCF8027B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256
 header.s=protonmail2 header.b=NW8l7fiz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1795630843; x=1795890043;
	bh=HLMKd4e7tUN1BI/5i59NiQ3iisAEYVyaq6Mgpiu3xe8=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=NW8l7fizLCn9Zo9e0tqJyBV8PmTDI5dPHoox4hO7JAmj+0cA1vgNSKXFxFtOvAOtg
	 0qa6WER9TjlNChjKYPxz7YrXSpqyTO8zPZBwXK5dx43bfpflnrTybl/vkf83lExJcJ
	 4Hg297n7AyveDgnISKYIe1KOHGrULZGiXlp7rhhu7rjjk3f98vu5HYmpUCfH3Ai0gF
	 WWAF/R+JYobsLukv6fCXI4rgRz0XRfDi8I1+e4f3DfstodntSxezzPWfjuEzIh6NqB
	 t1wENkfxbxEJWIsch9hdE2/lcqGCqyfgJlYlbsB0vM/3mC4SkbHg9Q3mcAMrBQYWlj
	 BPFVz8iylMPvQ==
Date: Wed, 25 Nov 2026 18:20:39 +0000
To: "alsa-devel@alsa-project.org" <alsa-devel@alsa-project.org>
From: =?utf-8?B?ybnHncqHx53UgA==?= <PeteriusObicajni@proton.me>
Subject: Issue with input audio when using a wye splitter
Message-ID: 
 <wTRufjBz_D6t4Rz8iSGfOZx5H2bhHGRbUxWRChAJT0MIxO9Gc2WIV6NC8x76WbScG1HIT9mXe-nS9pQS9YOZyBdS2HFMxuRmZ_uB1qI6YTg=@proton.me>
Feedback-ID: 165891618:user:proton
X-Pm-Message-ID: cea81a5f4490addd13abe617bfa7776709a604bf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MailFrom: PeteriusObicajni@proton.me
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: TTEEYZWQBM2YWOFTAM54KDYZF7QBDK2N
X-Message-ID-Hash: TTEEYZWQBM2YWOFTAM54KDYZF7QBDK2N
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:30:43 +0000
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=utf-8
X-Content-Filtered-By: Mailman/MimeDel 3.3.10
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/TTEEYZWQBM2YWOFTAM54KDYZF7QBDK2N/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

SGksCkkgaGF2ZSB0aGUgS2l3aSBlYXJzIEJlbGxlIElFTXMgd2l0aCB0aGUgc2luZ2xlIDMuNW1t
IGphY2sgd2l0aCBtaWNyb3Bob25lIGFuZCBhIHVncmVlbiB5IHNwbGl0dGVyIChodHRwczovL3d3
dy5hbWF6b24uZGUvLS9lbi9kcC9CMDczWkREVEgyP3JlZj1wcHhfeW8yb3ZfZHRfYl9mZWRfYXNp
bl90aXRsZSkgYW5kIGkgaGVhciBhdWRpbyBqdXN0IGZpbmUgYnV0IG15IG1pY3JvcGhvbmUgZG9l
c250IHdvcmsuIEkgaGF2ZSBhIGdpZ2FieXRlIGI3NjBtIGRzM2ggZGRyNCBtb3RoZXJib2FyZC4g
SSdtIHN0aWxsIHByZXR0eSBuZXcgdG8gbGludXggc28gaW0gbm90IDEwMCUgc3VyZSB3aGF0IGl0
IGNvdWxkIGJlLCBidXQgdGhlIHNhbWUgc2V0dXAgKGllbXMgcHV0IHRocm91Z2ggdGhlIHNwbGl0
dGVyIGFuZCB0aGVuIHBsdWdnZWQgaW50byB0aGUgZnJvbnQgaW8pIHdvcmtzIG9vdGIgb24gd2lu
ZG93cy4KCldoZW4gaSB0cnkgdG8gcmVjb3JkIHNvbWV0aGluZywgYWxsIGltIGdldHRpbmcgaXMg
ZW5kbGVzcyBzdGF0aWMgYW5kIHdoZW4gaSBzcGVhayBpdHMgYmFyZWx5IGF1ZGlibGUuIGFsc28s
IHByZXNzaW5nIHRoZSBidXR0b24gb24gbXkgSUVNcyBzcGlrZXMgdGhlIGF1ZGlvIHZvbHVtZSBi
YXIgdGhpbmd5IHRvIHNvbWV0aW1lcyA3OSUgb3IgMTAwJSBhbmQgZHVyaW5nIHRlc3RpbmcsIGEg
bG91ZCBjbGljayBjYW4gYmUgaGVhcmQuIHdoZW4gdGhlIElFTXMgYXJlIG5vdCB1c2VkIGluIHRo
cyBjb25maWd1cmF0aW9uIGFuZCBhcmUganVzdCBwbHVnZ2VkIGluIHN0cmFpZ2h0IGludG8gdGhl
IG1pYywgdGhleSB3b3JrIG5vcm1hbGx5LCBidXQgdGhhdCB3YXkgaSBjYW50IHVzZSB0aGVtIHRv
IGxpc3RlbiB0byBzdHVmZi4KCkl2ZSB0cmllZCBtZXNzaW5nIGFyb3VuZCB3aXRoIHRoZSBwaW5z
IGluIGhkYWphY2tyZXRhc2sgYW5kIG1lc3NpbmcgYXJvdW5kIHdpdGggc29tZSBzdHVmZiBpbiBh
bHNhbWl4ZXIgYW5kIHRodXMgZmFyIG5vdGhpbmcgaGFzIHdvcmtlZC4KCihleGN1c2UgbXkgY3J1
ZGUtaXNoIGxhbmd1YWdlIGhlcmUsIGJ1dCkgSWYgeW91IGZpbmQgdGhlIHNvbHV0aW9uIHRvIG15
IHByb2JsZW0sIGlsbCBiZSB2ZXJ5LCB2ZXJ5IGdyZWF0ZnVsCgpjaGVlcnMu
