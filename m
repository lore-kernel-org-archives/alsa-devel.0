Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51143606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=P958R1cj;
	dkim=pass (2048-bit key, unprotected) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=o5+oNAv8
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id DFD97601F7;
	Wed, 30 Dec 2026 17:31:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz DFD97601F7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648274;
	bh=fruK/wqopYGX1pkSeHVsQ6ypVo7SA2ytaw4ufPUbL+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=P958R1cjhfIBkkkDrrA5xaMO+FwJ/A8dS8BHQcDJC1EJaEJQ6EejjOfF5jE+Pu/Dl
	 InWt13ABc4OxSk8hzrW+eqJAGx+XIkH45fF8xoit5pbM8DjQ+tgg3vHaOoZE8d99gu
	 PBY2L0+UnE8Jbt1CHCBrCCMkbmJcEoDe8X4q8Vyc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B71CEF805F1; Wed, 30 Dec 2026 17:30:46 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 219F8F80606;
	Wed, 30 Dec 2026 17:30:46 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 95B7CF8053D; Mon, 21 Dec 2026 21:09:11 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797883747;
	b=Pr7/cSQTw2BMb42Hge/LND6IPMFdng2cWstSLAlDWZTmqrHYbfAgq3RBT2NmHOHBjUsj
	 Vbqn17YjGqH9RbO5a3Pd/eYlKlaFdCC3PcXLKSjL/ZHTsU8HjE3tSZeteM4NYj0TjmO28
	 AjzaIbVC/f7DKDXhCTtpMyGTIb4l4YvpO/AEoJSZbQhn6zXoOJGj2fHzCvqDtB0uXT/Kk
	 PiLfStgbJQaDDliTSKfDTLhU1fpIj0bBOMT1sFZkWBpMAf8qOMAJq6T4FjJGjoIU/uh1D
	 5neVeRUaYkXHn4honqgjEDa4AdxEiUXtU1Sq1PYyKuvq8eqGfMFrhXcPu8C4RuAgWuw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797883747;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID;
	bh=fruK/wqopYGX1pkSeHVsQ6ypVo7SA2ytaw4ufPUbL+E=;
	b=MpXmufiRyxTKV2F+7wbkW4o0WJxZkPeY+Pl8Gmfee1yQGnTfpwuVprDjqxEpabLkNHh4
	 dAdUdy1381/sRgYH4jlzpUEH0E0aemgbQDxIwspPJj8KOj9i7HfjOjbgZNjGRUdlFZcdu
	 uvjeT6/SLoxuoESds43X7LRFnd6XDJJb3maJF8noit6uChlEDY94MEojevtsNNMX/lH+k
	 /qKW4am7EqlExm+2M/82lV0THRl9PBTjenrpZUaSRXoXBKRjzh9Hq1CEnFPhSQAUGYn0R
	 WCvGgXOBWfwBClABQcLwAQqg8X4Gc7d4KE+yJ1J5fqCZTrDTb5qSOyxJm28HppFEqLw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256
 header.s=default header.b=o5+oNAv8;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 631BBF8049C
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 21:09:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 631BBF8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256
 header.s=default header.b=o5+oNAv8
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id C2D33FCD84;
	Mon, 21 Dec 2026 20:09:04 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XuEVh8RWQ9hT; Mon, 21 Dec 2026 20:09:02 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net B8622FCD83
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797883742;
	bh=fruK/wqopYGX1pkSeHVsQ6ypVo7SA2ytaw4ufPUbL+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=o5+oNAv89h6PsxvgPb6CcfrS0Qdb9j1Qq6VwU5e0eCyLZzVDJSpwVbOks+sVCJkjk
	 +ltlJjs2sYPObFE9SJY4+cPVBR6ur147eRpOSb9b3Iwqbhu/9PCIPEs0qtUOeyTtxH
	 QyjH2ahQP+PFZgPEOmVIrXAAfqRfOgOtkmkOmO+SvfcE6jZa4b3hMhGNSO89bM9G/T
	 7tzXEMps4Ig+hllYFoWV2Vm6MB0EIB3MPQIV6jtOC0NX0yGHDs8Cdy2F0OBVht3Jj3
	 aWW/KKXFtkgfs68Ir9A5KxhTDscWGtDdfwx9bBi3SkpUZ5AwIE3xmm0POBY4GwZVgr
	 xgK2lfUycf02A==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Sasha Levin <sashal@kernel.org>
Cc: Denis Yakovlev <mfthesun@vivaldi.net>,
	patches@lists.linux.dev,
	stable@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Enable bass speakers on
 HONOR MagicBook Pro 16 2024
Date: Mon, 21 Dec 2026 23:08:57 +0300
Message-ID: <20261221200857.70700-1-mfthesun@vivaldi.net>
In-Reply-To: <20261221171316.1184659-701-sashal@kernel.org>
References: <20261221171316.1184659-701-sashal@kernel.org>
Content-Transfer-Encoding: 8bit
X-MailFrom: mfthesun@vivaldi.net
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: O7JOSODLNOMEHPI6S3Q2HVTNDTDMTZWT
X-Message-ID-Hash: O7JOSODLNOMEHPI6S3Q2HVTNDTDMTZWT
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:30:41 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/O7JOSODLNOMEHPI6S3Q2HVTNDTDMTZWT/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>
X-Archived-By: <archiver.kernel.org>

Hi Sasha,

Please take 5cc1749b5f154 ("ALSA: hda/realtek: Drop unneeded DAC override for HONOR MagicBook Pro 16 2024") together with this backport. It drops the unneeded DAC override and corrects the speaker descriptions in the original commit.

af53cdc10cdea is optional and only needed for headset microphone support.

Thanks,
Denis
