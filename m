Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E605F606A683
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=kcLbGYjW;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qLGZDSWR
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id E1DDC6034D;
	Fri,  4 Dec 2026 20:40:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz E1DDC6034D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413267;
	bh=+rKhzKrcewnpk0ghqKd8a5aHZHYbs5WEqVTngKZgn0k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=kcLbGYjWBS6xD7FFHeij6s/fTfEXXrv+Yt4QzPR3ke0yzHpoq7UuRjvHiDnEey1xV
	 W0daQK4XoW93GRD7JmN8RvVFua+D6Wsszye7ySraMU2FIgbHa3mMLPYYEkphyYOKCd
	 PmM8Mk7E4QyyHl1Q6Kw74cwFg63nC/Ju2eBRkMZk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 03699F8061F; Fri,  4 Dec 2026 20:40:19 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id AB62DF8061D;
	Fri,  4 Dec 2026 20:40:18 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A9294F80552; Thu,  3 Dec 2026 14:03:57 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=95.215.58.11
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796303036;
	b=kKzq0CwTA5zZDa0ZkeYxXTWRcbadPpDxDeEMlDKQ0eOXEuwI7hqaevi2osmm2IOhZcQz
	 9OWSh2XyJPzG/xuVkrExc1bnOPfGluQPiqysmAidvz/pWCQr4qsOelXokFRoRrJSZU6UK
	 +yoSYS0wxCV4012FE7w8d9YfKkcrYwsROK83MAfHxSh/SQr6r2cp//2cxLxG6sev2ZT+7
	 /Kpj3XIyYwR2BuhNSIeHZvCdD+A1/NFl1Jclrns4yuPhZ8rrtXUpp8/uFe4D9ukhJXIAP
	 48Z61PARYofOZE9YENW2+okzm7JVQnRDX06LqlZ1kuSmQKOe7lMCtYLjwRc6GODGcTw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796303036;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From;
	bh=+rKhzKrcewnpk0ghqKd8a5aHZHYbs5WEqVTngKZgn0k=;
	b=r6XypU/1WM0VyoPdVfMf7AarLjl8TzFSNUtKypALlznnTklESh+KjKrc5NxG2SpJE3Y/
	 moK7+eMrgawKLjVeFLLvJRX4MvKVKEWROOOxNBkuk06MiN6clfQ3mz4/aG+SdECWlPYoB
	 uOUtkdziyoMk7TxA/ZLMzDi1OBgS5nciBFxL6yAof+KfO4ZemMUJmy4X4di0wutdwLxVm
	 q5EjGQmLmqPBwmiR4zFh9niMFFOXdqu6RuCcwaqIaT8CTNA8jXIY4UQJgFuLC1jHahe6v
	 1QO0AttuXzJH6Z3g3povACXoiAFQlekVvj9jTmMcE+jSKcBhxKL6gXNi5zZCd4DRlgw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=qLGZDSWR;
	arc=none smtp.remote-ip=95.215.58.11
Received: from mta1.migadu.com (out-11.mta1.migadu.com [95.215.58.11])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 97EBEF8012A
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 14:03:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 97EBEF8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=qLGZDSWR
X-Envelope-To: alsa-devel@alsa-project.org
DKIM-Signature: a=rsa-sha256; bh=+rKhzKrcewnpk0ghqKd8a5aHZHYbs5WEqVTngKZgn0k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796303029; v=1; x=1796907829;
 b=qLGZDSWRmbLwwsddn1z0SDnYrhpsoWVySHyN6NjGynk7zoAre7i1bcCXV8aAn1voU2QZPUNc
 q/Nc8wEVlj8sPYkCy7z899z7jDSgB7Ev76tF3ddO2Z9tnMtVfjk7Kr/AUSWiDPPD0TGHdk+38I3
 4qnbCadezFRKWsy5ART3z8kE=
X-Envelope-To: alsa-devel@alsa-project.org
Received: by smtp.migadu.com with ESMTPS id af174f3fa9e94f76;
	Thu, 03 Dec 2026 13:03:48 +0000
X-Mizu-Trace-ID: af174f3fa9e94f76
X-Migadu-Flow: FLOW_OUT
Message-ID: <38822201-42c1-4caa-8adb-fffbcd6fcb96@linux.dev>
Date: Thu, 3 Dec 2026 13:35:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: reply: [PATCH v3 1/3] ASoC: codecs: add SN622x SDCA SoundWire
 codec support
To: qianghua.wang@senarytech.com, 'Mark Brown' <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, alsa-devel@alsa-project.org,
 'Liam Girdwood' <lgirdwood@gmail.com>, 'Jaroslav Kysela' <perex@perex.cz>,
 'Takashi Iwai' <tiwai@suse.com>,
 'Cezary Rojewski' <cezary.rojewski@intel.com>,
 'Peter Ujfalusi' <peter.ujfalusi@linux.intel.com>,
 'Kai Vehmanen' <kai.vehmanen@linux.intel.com>,
 'bo liu' <bo.liu@senarytech.com>
References: <20261202022209.77448-1-qianghua.wang@senarytech.com>
 <20261202022209.77448-2-qianghua.wang@senarytech.com>
 <7b068354-633e-4b51-8e19-210400998b5a@linux.dev>
 <00f501dd82c7$75bc9960$6135cc20$@senarytech.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <00f501dd82c7$75bc9960$6135cc20$@senarytech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MailFrom: pierre-louis.bossart@linux.dev
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: O4K4XOOHOBKXE42AHK544TZM6VYCJQAT
X-Message-ID-Hash: O4K4XOOHOBKXE42AHK544TZM6VYCJQAT
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:06 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/O4K4XOOHOBKXE42AHK544TZM6VYCJQAT/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/3/26 02:41, qianghua.wang@senarytech.com wrote:
> Hi Pierre,
> Fair point on ordering — I’m not trying to land a one-sided extract that only SN622x uses without a plan for SN624x.
> Why SN624x stays on the existing driver in this series
> SN624x is already in-tree and validated on real platforms. This v3 series is driven by SN622x bring-up and review feedback (including reducing duplication with 624x). Pulling SN624x onto senary-sdca-sdw-common in the same series would mean a large mechanical refactor of a driver that is working today, with extra retest on jack/UAJ + speaker + DMIC paths we don’t want to destabilize while 622x is still new.
> 
> What I’m proposing instead
> This series: add senary-sdca-sdw-common.c and wire it only into the SN622x module; leave sn624x-sdca-sdw.c unchanged.
> Follow-up (separate patches): switch SN624x to the same helpers once SN622x is settled — same split you’d expect: common helpers first (or with 622x as reference), then a SN624x-only refactor with its own Tested-by / CI and no functional change intended.
> If you’d rather block 622x until 624x is converted first, I can do that, but my read is that maintainers wanted to see decoupled products (622 ≠ 624) without forcing a big 624x churn in the initial upstream series. Happy to follow whatever ordering you and Mark prefer.

My preference as a reviewer is to focus on what's different between
drivers or specific to a given hardware version, rather than scroll down
pages after pages of identical stuff. It's boring and difficult to review.
I don't view the extraction of common parts as a major risk for the
existing SN624 but it's not zero-risk either - every refactoring can
lead to mistakes.

Mark, what would you recommend?

