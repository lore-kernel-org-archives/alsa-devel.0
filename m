Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5E2606A32C
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=hbMXxvfk
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id ABBD960326;
	Thu,  3 Dec 2026 23:23:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz ABBD960326
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796336649;
	bh=0z3fR+ACd3RYPJhm0cdroFLcHlAwnelSCfxp9VJ2kdg=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=hbMXxvfkQJwY85rhzKdIexldE3+7tSIGGuD0dVAe6vf09bzruaq735xWgZ52Ns56k
	 lbuTgUTbPs1THDG9aMNeuPFJ++zRIi0VMZA26k0i+QTRyjsHGPo2cQ1bNLe7jOOlbB
	 P1AZ3NINUHeT1DY8PhXEf4gUEu5bJ7jhxq/ZMz+U=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2BA31F805FF; Thu,  3 Dec 2026 23:23:37 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 635D8F805F6;
	Thu,  3 Dec 2026 23:23:37 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 01D39F80552; Thu,  3 Dec 2026 23:23:29 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796336609;
	b=EgqFRV+TWXQAq+FN/wboujRfopH9wH3qPDdVDOU0atV8iim33gGnixGL7WiOKNVwqWjn
	 Py2HjlKjZcre8iya48Ntah8hSc7Z77MMD6nEKly8kK3dB5C4TM0UgyOzChDxfiinIwqrj
	 Ztq0pnoQiYgh+rwfj9Hk6nIcGAj3hF0+ryDBWemGucaYJgii3SNnPvobfI9DJTEcbO7Py
	 rlgq/Rptc8k6ChYwEHJRIHg4fD91+Bz287riPY5bVFZv9YxE1SqZFKxbpIQd819F8WqlI
	 PE9QAuLzXrzHhZUiTM1AQdqyN+9VtEbNkw3Y0rmjoEzhm/5JQ1qc/TogdY2hKTfb0vg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796336609;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=0z3fR+ACd3RYPJhm0cdroFLcHlAwnelSCfxp9VJ2kdg=;
	b=E4z34sYI1wLpBYQkik+gryKJSySbJv0Pvwaw0oe04RGfIdBsU+cXeU9Uavo3JzlkaSy/
	 vnSKivhv6+cT/i+xf7KX4R5TETIhrO3Qi7kLxULcaIzMADExyAu+A5KWz5bIazbgAfQZu
	 Eu6A1tXTcjboJHicq9XwH+9d5xHH3vD7juXeKLQBwolWGtYxMncvQ/6JW7Bq86ZeiuuO+
	 ywBCDOtuaR04axnCvbQ93yT9mx7nsJVegcLDVaxEUnewn48/yzfAoKDBGQ56TGpqDMoQ3
	 /nAM6esTxybN/jF9DbnLvl3ots4RynyDq3wE73e9bWn1JFS160NRUnPBtG61KZGEvOg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id F0B9FF80217
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 23:23:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz F0B9FF80217
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18eddea07da8eb00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/940@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/940@alsa-project.org>
Subject: codecs/hda/hdmi.conf: drop "Output" from the device description
Date: Thu,  3 Dec 2026 23:23:30 +0100 (CET)
Message-ID-Hash: 2XMYYJSF6TJ7HJGXUPNXB7GJ64SCWVAE
X-Message-ID-Hash: 2XMYYJSF6TJ7HJGXUPNXB7GJ64SCWVAE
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2XMYYJSF6TJ7HJGXUPNXB7GJ64SCWVAE/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5NDAgd2FzIG9wZW5lZCBm
cm9tIGZlbGFndW5kOgoKSERBIEhETUkgZGV2aWNlcyBhcmUgYWx3YXlzIG91dHB1dHMuIFdpdGhv
dXQgVUNNLCB0aGVpciBwb3J0cyBhcmUgY2FsbGVkICJIRE1JIC8gRGlzcGxheVBvcnQiLCB3aXRo
IFVDTSwgaXQgaXMgIkhETUkgLyBEaXNwbGF5UG9ydCBPdXRwdXQiLiBUaGlzIHVuaWZpZXMgaXQg
dG8gdGhlIHNob3J0ZXIgdmVyc2lvbi4KClNvIGluIHByYWN0aWNlLCBpbnN0ZWFkIG9mIHRoaXM6
Cgo8aW1nIHdpZHRoPSI0NjgiIGhlaWdodD0iNTA0IiBhbHQ9ImJlZm9yZSIgc3JjPSJodHRwczov
L2dpdGh1Yi5jb20vdXNlci1hdHRhY2htZW50cy9hc3NldHMvMGQ0ZDU0N2YtNzBjMi00OTlkLWEy
ZTMtODMwYmQ4MDFkYjJjIiAvPgoKd2UgZ2V0IHRoaXM6Cgo8aW1nIHdpZHRoPSI0NTciIGhlaWdo
dD0iNDkzIiBhbHQ9ImFmdGVyIiBzcmM9Imh0dHBzOi8vZ2l0aHViLmNvbS91c2VyLWF0dGFjaG1l
bnRzL2Fzc2V0cy8wMjJlYmVhMS04YzU5LTQ0MTItYjM0Yy03ZDI5NWM4YjlmN2EiIC8+CgpJIGFt
IG5vdCBzdXJlIGlmIHRoaXMgc2hvdWxkIGJlIGRvbmUgZm9yIG90aGVyIGNhcmRzIGFzIHdlbGws
IGJ1dCBJIHRoaW5rIGZvciBIRE1BwqBpdCBkZWZpbml0ZWxseSBtYWtlcyBzZW5zZS4KClJlcXVl
c3QgVVJMICAgOiBodHRwczovL2dpdGh1Yi5jb20vYWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYv
cHVsbC85NDAKUGF0Y2ggVVJMICAgICA6IGh0dHBzOi8vZ2l0aHViLmNvbS9hbHNhLXByb2plY3Qv
YWxzYS11Y20tY29uZi9wdWxsLzk0MC5wYXRjaApSZXBvc2l0b3J5IFVSTDogaHR0cHM6Ly9naXRo
dWIuY29tL2Fsc2EtcHJvamVjdC9hbHNhLXVjbS1jb25mCg==
