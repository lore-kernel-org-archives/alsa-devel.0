Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D15606A321
	for <alsa-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=vtRQ9qQU;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=XgDroSY+
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 103D960215;
	Tue, 15 Dec 2026 12:19:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 103D960215
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797333580;
	bh=6gciYMmuRJ9kO/j40EqPMjIAHvE710+AuAWXkvpUvQk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=vtRQ9qQUTpu0jblSNsYJsPup6Nr/d/zITN9MjozA4tp3TTSXfdf4g8LsaizhErZ98
	 purZJh73DPQTQEez7VfR7mo03Uel5BfjbD7fdnL0IJPh4ZDr0iLzjhsQ6TqlCrXkt8
	 NWEDLMEHnmzyxPdcaiSfvTeWhmSXI7XehFkcvzdU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 046B6F806C2; Tue, 15 Dec 2026 12:19:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 713CEF806C7;
	Tue, 15 Dec 2026 12:19:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 89EA9F80568; Tue, 15 Dec 2026 12:19:00 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=185.244.194.184
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797333539;
	b=mwLh2Hm+KUZAAnsyPGmcia55LFkpdHAuvSb8MooqVM03ALF6cCseMBBai0zh73rb2z/A
	 I+ihYzYQ0zR5f701q1Yx6mndI505xhg3xwe4sFsUwkl3TjOyhCyOz1RsP+y0dJR6VNBV7
	 mQ59EX5LmBeeU7TqRS9oAlfQ78v+l1bkoHhgBUnHQ2eJl0JF+GsJg2gKz3WaoQH76f1e+
	 mGWomsPlDNPWxKshDDnnZCLz/T7Oqt+oYYkS1peFRMBAt72WJg8USC0G97hbIeqhnSooo
	 9Yncv+lIBUvaB5M3XXT71NyCkDc84+gz+lWIhXKyDK7FSO62NHHBHpSfh373fXs38TQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797333539;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From;
	bh=6gciYMmuRJ9kO/j40EqPMjIAHvE710+AuAWXkvpUvQk=;
	b=lsGZtaCZuqnlkS4mMXeg8D+Oggmsve2WEe4da50GdQRYxqyeVDnsfRW7KG4SKzEd2kXG
	 1cqZsirJF5C+aoHl5xI3y4j0acfnvkT6soyinaMXyiEniQxtC/kH+BXVQqZhzS6shXE9/
	 HFQLLGz0UFZKN1Ch44otc1tXZ3op3pcmVIEW3k42aAcWhaSITALi06OL2HwELaUHLzbs6
	 Ne01z/2TZ+rzhznRReb58LOD7jFsQVz8CfKY/3uR1lg+9EJtJvukSKg/5vi6RggDHIHq3
	 y9mfHtdgjQ6IbZwcugEzEpjvt4ACuB2Tk+S/3dhTClt0EqMOZyQ/5Vh/qL4m18o6Efg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256
 header.s=key2 header.b=XgDroSY+;
	arc=none smtp.remote-ip=185.244.194.184
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de
 [185.244.194.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id B4495F80162
	for <alsa-devel@alsa-project.org>; Tue, 15 Dec 2026 12:18:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz B4495F80162
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=leemhuis.info header.i=@leemhuis.info
 header.a=rsa-sha256 header.s=key2 header.b=XgDroSY+
Received: from relay01-mors.netcup.net (localhost [127.0.0.1])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jpZLT6YMmz9Sxl;
	Tue, 15 Dec 2026 12:18:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797333537;
	bh=6gciYMmuRJ9kO/j40EqPMjIAHvE710+AuAWXkvpUvQk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=XgDroSY+riSYLV0L0PLmN/ITw0RGNAi+G6Opzde5qrmlXaFuVRkNLH7RolW3xTHxw
	 +Vh6OXrae8Qv6Cu1usabZC537a64uGmN3rZ6W+KP7pTfA80SDIyTmQuIISdsD+8WGu
	 iz4M6MdsE/P3hH3szCk33kyNJEef4S3A4rIcfECud+Q/KvywvJ4jseOvT1m4Hp/LmK
	 gNquG8ILfzQsXurqUaWrisRtqJXcHPRWg2neHFTR7cDP9dx6yJAwWwcf1KB0eP06Jh
	 SizDAC+TS8EN6GiAw33OpzwsG3B9giEdCQZhR8+ukxs5HRzHWLQgpUrOY1t6w3zOcd
	 CohXKt9uxSKyw==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jpZLT5qW6z805T;
	Tue, 15 Dec 2026 12:18:57 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits)
 server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jpZLS6yDXz8vLf;
	Tue, 15 Dec 2026 12:18:56 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown
 [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 2C9F85FC7C;
	Tue, 15 Dec 2026 12:18:48 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f)
 smtp.mailfrom=regressions@leemhuis.info
 smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <1b984b64-bb63-4c94-8f25-1975d315196a@leemhuis.info>
Date: Tue, 15 Dec 2026 12:18:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Regression: USB audio crackling on DAC SMSL DO400 (snd-usb-audio)
 introduced in 6.18.66
To: lmxty <lmxty@posteo.net>, regressions@lists.linux.dev
Cc: alsa-devel@alsa-project.org
References: <e9af2fe0-1266-4afd-9736-ee4ee3204c0e@aerion>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <e9af2fe0-1266-4afd-9736-ee4ee3204c0e@aerion>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: 
 <179733352849.3062747.16373562538509676375@mxe9fb.netcup.net>
X-NC-CID: 6DIAXrZWFzc+EzKA2qV2q1xI9qLoQUp/hSPkEYURmHYevmV0KPA=
Message-ID-Hash: QB3KAQSBFIRMJB4V2V26FDICI2YJX36N
X-Message-ID-Hash: QB3KAQSBFIRMJB4V2V26FDICI2YJX36N
X-MailFrom: regressions@leemhuis.info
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/QB3KAQSBFIRMJB4V2V26FDICI2YJX36N/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/4/26 21:52, lmxty wrote:

> I am reporting a regression in USB audio playback with my SMSL DO400 DAC.
> Good kernel: 6.18.65 Bad kernel: 6.18.66 (and later, including current 7.x)

Please be more specific what "including current 7.x" means. The
important thing to know would also be: is 7.4-rc7 affected?

And the lack of replies indicates that nobody has an idea what's wrong,
so I guess you have to run a git bisection to indetify the change that
broke things (or start by checking if a revert of the code you suspect
helps).

Ciao, Thorsten

> Hardware: DAC: SMSL DO400 (USB Audio Class, XMOS-based)
> Appears in ALSA/PipeWire as: alsa_output.usb-SMSL_SMSL_USB_AUDIO-00.analog-stereo
> Connected via USB
> 
> Symptoms:
> Audible crackling during normal playback on the SMSL DO400.
> The problem appeared starting with kernel 6.18.66.
> No errors or warnings in dmesg, journalctl, or pw-top.
> Recording the monitor of the playback sink produces a clean file:
> pw-record -P stream.capture.sink=true --target alsa_output.usb-SMSL_SMSL_USB_AUDIO-00.analog-stereo test.wav
> Playing the recorded file back has no crackling. This indicates the digital stream leaving PipeWire/ALSA is clean and the issue occurs in the real-time USB isochronous / feedback path.
> 
> Additional notes:
> Suspected related change in 6.18.66: ALSA: usb-audio: Drop capture packets with bogus actual_length (and possibly other recent implicit-feedback / packet handling changes). Many XMOS DACs rely on a feedback endpoint even for playback.
> I am happy to provide more details (lsusb -v, /proc/asound/card*/stream*, pure ALSA test results, different sample rates, etc.) or test patches.
> Thank you.
> Best regards,

