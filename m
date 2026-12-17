Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D793606A31D
	for <alsa-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=lI3CYlKO
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B3D9E6020A;
	Thu, 17 Dec 2026 23:14:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B3D9E6020A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797545656;
	bh=LtZ7XX9LJzX770nw3T8kAbQ4HNQJDEbgjWXEomOBBl4=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=lI3CYlKOYiB8EO+xPzIh43wlIThtt4I5X16+bByi34QG2FVUf1oclWhC5sNAkv7TN
	 iqIpgEW48o2/mygMT34noKGhQJ3mZgXKniSe5MQt3CeQPGYEfqV+bGzjyi6UN6yU7y
	 ugy5S8FprRQzp8Nm9xH4cmsCvpVl65AWaOJQy7CU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D6DF8F80693; Thu, 17 Dec 2026 23:13:19 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 325A8F806A0;
	Thu, 17 Dec 2026 23:13:19 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5E160F8067E; Thu, 17 Dec 2026 23:13:13 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797545592;
	b=qOTsrgLcKFxzYBrcMrWO4FDIqfcYeZc2Rxloa56EptWYCLWINdpLxNPkczHYTqSawfuI
	 9AsR1Ux7DFykMbXu1RJzorPRmNV6ZgyV17YuBOGLBk0pv3UOjCBfxiM7g6vBByM6s9dhq
	 SUS5PTUo2+mt8f8rNlvNFku/TcCFwek/tdGAY0kBw2e8tjis3Ky1hOMib0EGoo5Z+u3D5
	 H4bIYHqHsNY2P/mPqQzaUA+6HocOGc5xdlG2N3Ka+ISY0SyUFsex7uWtVAzzJvfs9IzNq
	 vJGYQzjP8sEOa7jshi48yEZp2NhneZqS883JzPtnE5olbCLCRKUCPK6aj97U6PaW3DA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797545592;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=LtZ7XX9LJzX770nw3T8kAbQ4HNQJDEbgjWXEomOBBl4=;
	b=fc60/u6QIeqGkJwAwdUe6LuJh32yrjUPP+EAgy/9qmSwlgrk9C+zPpVap/sWBjpr75We
	 csnZA5YbClYqaznoQnWtocKqAmlZUA1gGSF70/TrUBbRL0SepM0lxd6z290Ft8pUVRzC9
	 R56kykGX0P9HGF3ZKj2PuuCZzr689kcEA5OAZne+KVnRclaiDHd4deAdjZCcuVen1fzpY
	 e5lo+4o7FImqO1u6MWGQHqO+audoFivSB4EQLu1ZEpbVOg1everW/qdbyiasWLeRBqyE2
	 VJ/4TapGgyrj0NIpQKuAqZ71vmslx3QWghLRZNKoEBN6231eiAu3qL6SiYETC9GYeSA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id EF415F80621
	for <alsa-devel@alsa-project.org>; Thu, 17 Dec 2026 23:13:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EF415F80621
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f22a30ecd90500-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/550@alsa-project.org>
References: <alsa-project/alsa-lib/pr/550@alsa-project.org>
Subject: ucm: store the .Boot sync time in boot_info()
Date: Thu, 17 Dec 2026 23:13:13 +0100 (CET)
Message-ID-Hash: XION227LGBWQJMBUNUWM56UZVC64LSHH
X-Message-ID-Hash: XION227LGBWQJMBUNUWM56UZVC64LSHH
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/XION227LGBWQJMBUNUWM56UZVC64LSHH/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib pull request #550 was opened from hood:

`boot_info()` reads the 4 values of the `.Boot` control, but value 1 (sync time) goes into `*restore_time` instead of `*sync_time`, and then `*restore_time` is overwritten by value 2 anyway. So `sync_time` always stays at -1.

In `boot_wait()` that means `timeout > boot_synctime_val + timeout_guard` is always true, and the timeout gets capped to -1 + 5 = 4 seconds. Both the sync time stored in the control and `BootCardSyncTime` are ignored, so a BootCardGroup can stop waiting before the other cards show up.

One-character fix. I checked it with a fake ctl that has a `.Boot` element holding `{1000, 12, 0, 0}`: master reads sync=-1 (4s timeout), with this patch it reads 12 (17s, same as the code intends). Builds clean with `-Wall -W`.

<details><summary>harness</summary>

```c
/* .Boot card control = { boot_time, sync_time, restore_time, primary } */
#include "main.c"
#include <alsa/control_external.h>
static long long boot_vals[4] = { 1000, 12, 0, 0 };
static int f_count(snd_ctl_ext_t *e) { (void)e; return 1; }
static int f_list(snd_ctl_ext_t *e, unsigned off, snd_ctl_elem_id_t *id) { (void)e; (void)off; snd_ctl_elem_id_set_interface(id, SND_CTL_ELEM_IFACE_CARD); snd_ctl_elem_id_set_name(id, ".Boot"); return 0; }
static snd_ctl_ext_key_t f_find(snd_ctl_ext_t *e, const snd_ctl_elem_id_t *id) { (void)e; return strcmp(snd_ctl_elem_id_get_name(id), ".Boot") ? SND_CTL_EXT_KEY_NOT_FOUND : 0; }
static int f_attr(snd_ctl_ext_t *e, snd_ctl_ext_key_t k, int *type, unsigned *acc, unsigned *cnt) { (void)e; (void)k; *type = SND_CTL_ELEM_TYPE_INTEGER64; *acc = SND_CTL_EXT_ACCESS_READWRITE; *cnt = 4; return 0; }
static int f_i64info(snd_ctl_ext_t *e, snd_ctl_ext_key_t k, int64_t *mn, int64_t *mx, int64_t *st) { (void)e; (void)k; *mn = -1; *mx = INT64_MAX; *st = 0; return 0; }
static int f_read64(snd_ctl_ext_t *e, snd_ctl_ext_key_t k, int64_t *v) { (void)e; (void)k; memcpy(v, boot_vals, sizeof(boot_vals)); return 0; }
static int f_ev(snd_ctl_ext_t *e, snd_ctl_elem_id_t *id, unsigned *m) { (void)e; (void)id; (void)m; return -EAGAIN; }
static snd_ctl_ext_callback_t cb = { .elem_count = f_count, .elem_list = f_list, .find_elem = f_find, .get_attribute = f_attr, .get_integer64_info = f_i64info, .read_integer64 = f_read64, .read_event = f_ev };
int main(void) {
	snd_ctl_ext_t ext = {0};
	ext.version = SND_CTL_EXT_VERSION; ext.card_idx = 0; ext.poll_fd = -1; ext.callback = &cb;
	strcpy(ext.id, "Fake"); strcpy(ext.name, "Fake"); strcpy(ext.longname, "Fake"); strcpy(ext.mixername, "Fake");
	if (snd_ctl_ext_create(&ext, "fake", 0) < 0) return 1;
	snd_use_case_mgr_t *mgr = calloc(1, sizeof(*mgr));
	INIT_LIST_HEAD(&mgr->ctl_list);
	struct ctl_list *cl = calloc(1, sizeof(*cl));
	INIT_LIST_HEAD(&cl->dev_list);
	cl->ctl = ext.handle;
	list_add_tail(&cl->list, &mgr->ctl_list);
	long long bt, st, rt, pr;
	int err = boot_info(mgr, &bt, &st, &rt, &pr);
	printf("control holds boot=%lld sync=%lld restore=%lld primary=%lld\n", boot_vals[0], boot_vals[1], boot_vals[2], boot_vals[3]);
	printf("boot_info() err=%d -> boot=%lld sync=%lld restore=%lld primary=%lld\n", err, bt, st, rt, pr);
	long long timeout = 20 + 5, guard = 5;
	if (timeout > st + guard) timeout = st + guard;
	printf("boot_wait() timeout with BootCardSyncTime default (20s): %llds\n", timeout);
	return 0;
}
```

```
master:   boot_info() err=0 -> boot=1000 sync=-1 restore=0 primary=0   -> timeout 4s
this PR:  boot_info() err=0 -> boot=1000 sync=12 restore=0 primary=0   -> timeout 17s
```

</details>

Request URL   : https://github.com/alsa-project/alsa-lib/pull/550
Patch URL     : https://github.com/alsa-project/alsa-lib/pull/550.patch
Repository URL: https://github.com/alsa-project/alsa-lib
