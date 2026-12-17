Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A53D606A32C
	for <alsa-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=NJGQLVD/
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 886366020F;
	Thu, 17 Dec 2026 23:13:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 886366020F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797545634;
	bh=ma85fYQoJLHvJcbQ2+qWnZxm43MUYn0M38S1vjFsPgw=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=NJGQLVD/gxCDfVLZZlKVxszbuXJ5RNs/49ZCUk7VX35N2J3crXQZdjH57higZ5EaC
	 GMeg3i5b+C3weUCcu2Uq4AglC7nFiRC2xNTsmQCCGt/sIWtPHdP/n+Xm3GX/fQtKlM
	 8KPBa8V8vV/wRT0Yf7NddLB9MAha7IqtTwLXflI4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 08310F80671; Thu, 17 Dec 2026 23:13:12 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A9E43F8063E;
	Thu, 17 Dec 2026 23:13:12 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 66A64F80620; Thu, 17 Dec 2026 23:13:08 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797545587;
	b=VM28ynYoF67oM763YfI2K10myxI7UxezxyQrsQmupmPeXKZYbptf4ml2P7pILMzd/+2c
	 ucMKKR8SfDPhSxcRaQ9K/jvEbVV8XFerHb8gfY8wu8QFKRf3jx6/x/GL6GSEMfGIlw24v
	 JZ3O3MaCrC7WOsIucDPBMOveaEE8FQe5kqnBjmYYmWhWXm0dkG4qa5MVHezBjcwMeln8C
	 RuA3tWayZ4QXl6d/sdangsEVMTcDfTMp23cKiLXzcD04VfGF5d8MsrsLNcu+QPv8rDbZq
	 h4hVFQMU/h0RvatTwn5iCppnFGJfihk6v+AqTM8GXu+0dGsgTzeHAImpSblwvN95FGA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797545587;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=ma85fYQoJLHvJcbQ2+qWnZxm43MUYn0M38S1vjFsPgw=;
	b=rFQPOg//MRLsJz7zwpWQP5N6kASrJ/IZDBSigqFHAiDGVejErms4C0GaWbv9OrXdHIO4
	 PkHtV6s93tVSJwDUphRdsmP7qKJjLU88DBiGn/Q1S8ITr6XC1e2f0wVesaTwmBCi1tocc
	 7WWGTEaERyP4uYbgBjlGx2PJCzfR4z29HJioqOmOI5JcLl9OdvSPB1c0OtgNJqF1/BZF6
	 EXn8na73ql6so40HrxcL8vJvJVYmsDANOXg4cQS29EH8hXkFEeXQKNP7f/dEOo8/Y4yyG
	 qb0Qi6G5ytbvNk2fXs52rGs6OZ6ghoO7eCP6BNusfgkeS1QNg5GgWPhVusR2WJKYDgA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id B247EF8061B
	for <alsa-devel@alsa-project.org>; Thu, 17 Dec 2026 23:13:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz B247EF8061B
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f22a2ff122d300-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/549@alsa-project.org>
References: <alsa-project/alsa-lib/pr/549@alsa-project.org>
Subject: ucm: fix endless loop on unquoted labels= in cset-new
Date: Thu, 17 Dec 2026 23:13:08 +0100 (CET)
Message-ID-Hash: QDBHGCKQ7COQUB7V3P6UIO7UZOFH4MMA
X-Message-ID-Hash: QDBHGCKQ7COQUB7V3P6UIO7UZOFH4MMA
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/QDBHGCKQ7COQUB7V3P6UIO7UZOFH4MMA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib pull request #549 was opened from hood:

In `parse_labels()` the unquoted branch is `while (*s && *s != ',') l++;`, which never advances `s`. So a `cset-new` with unquoted labels, like `type=enum,labels=L1;L2 L2`, hangs forever. Only the quoted form is in the docs, which is probably why nobody tripped on it yet.

This advances `s`. It also stops at whitespace, otherwise the label list would eat the value that comes after it (`parse_cset_new_info()` already breaks on whitespace after each option).

I tested `parse_cset_new_info()` directly with the quoted form, unquoted at the end, and unquoted followed by another option. Master hangs on the unquoted ones, and with this patch all three parse to the expected labels. Builds clean with `-Wall -W`.

<details><summary>harness</summary>

```c
#include "main.c"
#include <signal.h>
#include <unistd.h>
static void on_alarm(int s){ (void)s; static const char m[]="HANG: parse_cset_new_info did not return in 2s\n"; write(2,m,sizeof(m)-1); _exit(2); }
int main(void){
  const char *cases[] = {
    "type=enum,labels='L1;L2;L3' 'L2'",   /* documented quoted form */
    "type=enum,labels=L1;L2;L3 L2",        /* unquoted form */
    "type=enum,labels=L1;L2,count=2 L2",   /* unquoted, followed by another option */
  };
  setvbuf(stdout,NULL,_IONBF,0); signal(SIGALRM,on_alarm);
  for (unsigned i=0;i<sizeof(cases)/sizeof(cases[0]);i++){
    snd_ctl_elem_info_t info; memset(&info,0,sizeof(info));
    const char *pos=NULL; alarm(2);
    int err=parse_cset_new_info(&info,cases[i],&pos); alarm(0);
    printf("[%s] err=%d items=%u count=%u rest='%s'", cases[i], err, info.value.enumerated.items, info.count, pos?pos:"");
    if (err==0){ const char*n=(const char*)(uintptr_t)info.value.enumerated.names_ptr; printf(" names="); for(unsigned k=0;k<info.value.enumerated.items;k++){printf("%s%s",k?"|":"",n); n+=strlen(n)+1;} }
    printf("\n");
  }
  return 0;
}
```

```
master:
[type=enum,labels='L1;L2;L3' 'L2'] err=0 items=3 count=1 rest=' 'L2'' names=L1|L2|L3
HANG: parse_cset_new_info did not return in 2s

this PR:
[type=enum,labels='L1;L2;L3' 'L2'] err=0 items=3 count=1 rest=' 'L2'' names=L1|L2|L3
[type=enum,labels=L1;L2;L3 L2] err=0 items=3 count=1 rest=' L2' names=L1|L2|L3
[type=enum,labels=L1;L2,count=2 L2] err=0 items=2 count=2 rest=' L2' names=L1|L2
```

</details>

Request URL   : https://github.com/alsa-project/alsa-lib/pull/549
Patch URL     : https://github.com/alsa-project/alsa-lib/pull/549.patch
Repository URL: https://github.com/alsa-project/alsa-lib
