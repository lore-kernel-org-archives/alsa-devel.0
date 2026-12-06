Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CCF606A31F
	for <alsa-devel@archiver.kernel.org>; Sun,  6 Dec 2026 13:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=iqHSlo7v
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7541560337;
	Sun,  6 Dec 2026 14:46:31 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7541560337
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796564801;
	bh=EPNwLiH6OZLEvLSEv9IrUFvZk+clNB8FtENENz63vyM=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=iqHSlo7vE97vHStgMRvyCELkXn/qwS7z63Ce2OiX/ftxzHaEdrQqzKuc32Zrkt/i5
	 M2+mTYVI83G6VPP/mQimIMGF1rTtNxWIZYS++gL8g2bJlJylVlihEa6ulXyS2DkBgH
	 s/0Rn7R8by7MxhSwWoKbKbiboO1uU0QUvfN1rc/0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 80C3FF80601; Sun,  6 Dec 2026 14:46:08 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DA463F805FE;
	Sun,  6 Dec 2026 14:46:07 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8C609F804B2; Sun,  6 Dec 2026 14:46:01 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796564760;
	b=mPYxIJfE+A1NOAnKrOtXzpYN1FdmDomKon11RH8rnebJAfI7fujlA7WHd/fk618lCDFh
	 8WS5odrnVxh1ER47myCfFeipTZORrP4HaB8xUWfxCR8/PYBShNmOwyFrLAQoOUVM3ttcI
	 53nb4e9ljIERtwFpwB+/vTyqZwdyCcDurpDHHuT+RSvvqG0nrCd5rKJdEWpIU73wZYl8t
	 OUn7BwtiKK9Ckosvc+AYMrkIVib7oZMdn1k/lMMNMAlrLYaiQwkB4GH/lBAu+nybAx6Bc
	 JoTsRhINz+xzm4dg/LiWFTVS9IytST8o26q8fOdpekNtPvna4Se9dqtdr8/SEBI5oZg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796564760;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=EPNwLiH6OZLEvLSEv9IrUFvZk+clNB8FtENENz63vyM=;
	b=frTfOsifKr24qzziK0tLN0vrXpEP2MsdnxnsW1USxDfxjqmzbQ2R842i4FXwFF2ORXmT
	 axd4Y9LRwnemcqcvKTzbvu7Fue6kWnkMDP84AyfUtRxQDkmwwWrxar9cW9tENzZJ4Lvah
	 xGNgKzj4Sf9c2J6cQY4GWi7ltewe5eeB/536vlUSLdcNS+wF6giLlH5L3QUK2eTYXK75l
	 0UFMo1dpI8xsJxkcb5sz532a9PpXfuehOzGcUKYX1PU8EA+8nkdsMhLLaIzRMpmCbm/De
	 aeCLrfSGzr7NZEsWiMBBGJeApWoAJz/ychazMQcYship5bDF0E08+lkVaZpm+EANYsg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 74801F800B5
	for <alsa-devel@alsa-project.org>; Sun,  6 Dec 2026 14:45:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 74801F800B5
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18eeae212c9fa300-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/545@alsa-project.org>
References: <alsa-project/alsa-lib/pr/545@alsa-project.org>
Subject: conf: USB-Audio: Add Shokz Loop120 to the IEC958 blacklist
Date: Sun,  6 Dec 2026 14:46:01 +0100 (CET)
Message-ID-Hash: JHLCHPH4QZBF4PRC6RV56ALT7BXIMSGF
X-Message-ID-Hash: JHLCHPH4QZBF4PRC6RV56ALT7BXIMSGF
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/JHLCHPH4QZBF4PRC6RV56ALT7BXIMSGF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtbGliIHB1bGwgcmVxdWVzdCAjNTQ1IHdhcyBvcGVuZWQgZnJvbSBm
dWppaToKClRoZSBTaG9reiBMb29wMTIwICgzNTExOjJmMDYpIGlzIHRoZSBVU0IgQmx1ZXRvb3Ro
IGRvbmdsZSBvZiB0aGUgU2hva3ogT3Blbk1lZXQgaGVhZHNldHMuIEl0IGhhcyBubyBTL1BESUYg
fCBJRUM5NTggY29ubmVjdG9yOyBpdHMgb25seSBvdXRwdXQgdGVybWluYWwgaXMgb2YgdHlwZSBI
ZWFkcGhvbmVzICgweDAzMDIpLiBBZGQgaXQgdG8gdGhlIElFQzk1OCBibGFja2xpc3Qgc28gUHVs
c2VBdWRpbyBhbmQgUGlwZVdpcmUgc3RvcCBvZmZlcmluZyBhICJEaWdpdGFsIFN0ZXJlbyAoSUVD
OTU4KSIgcHJvZmlsZSBmb3IgaXQuCgpXaGVuIHRoYXQgcHJvZmlsZSBpcyBzZWxlY3RlZCwgdGhl
IHNvdW5kIGdvZXMgdG8gdGhlIHNhbWUgaGVhZHBob25lIG91dHB1dCwgYnV0IHRoZSBkb25nbGUn
cyBQQ00gUGxheWJhY2sgVm9sdW1lIGNvbnRyb2wgaXMgbm90IHBhcnQgb2YgdGhlIHZvbHVtZSBw
YXRoIGFuZCBzdGF5cyBhdCBpdHMgZGVmYXVsdCBvZiAtMjMgZEIsIHNvIHRoZSBoZWFkc2V0IGlz
IG11Y2ggcXVpZXRlciB0aGFuIHdpdGggdGhlICJBbmFsb2cgU3RlcmVvIiBwcm9maWxlLgoKVGVz
dGVkIG9uIEZlZG9yYSA0NSAoYWxzYS1saWIgMS4yLjE2LjEpIHVzaW5nIHRoZSBVU0ItQXVkaW8u
Y29uZiBmcm9tIHRoaXMgYnJhbmNoOiB3aXRoIHRoaXMgY2hhbmdlLCBgYXBsYXkgLUQgaWVjOTU4
OkNBUkQ9U2hva3pgIGZhaWxzIHdpdGggIk5vIHN1Y2ggZmlsZSBvciBkaXJlY3RvcnkiLCBsaWtl
IHRoZSBvdGhlciBibGFja2xpc3RlZCBkZXZpY2VzOyB3aXRob3V0IGl0IHRoZSBmYWtlIElFQzk1
OCBQQ00gb3BlbnMuCgrwn6SWIEdlbmVyYXRlZCB3aXRoIFtDbGF1ZGUgQ29kZV0oaHR0cHM6Ly9j
bGF1ZGUuY29tL2NsYXVkZS1jb2RlKQoKUmVxdWVzdCBVUkwgICA6IGh0dHBzOi8vZ2l0aHViLmNv
bS9hbHNhLXByb2plY3QvYWxzYS1saWIvcHVsbC81NDUKUGF0Y2ggVVJMICAgICA6IGh0dHBzOi8v
Z2l0aHViLmNvbS9hbHNhLXByb2plY3QvYWxzYS1saWIvcHVsbC81NDUucGF0Y2gKUmVwb3NpdG9y
eSBVUkw6IGh0dHBzOi8vZ2l0aHViLmNvbS9hbHNhLXByb2plY3QvYWxzYS1saWIK
