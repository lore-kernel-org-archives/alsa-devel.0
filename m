Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D38606A31D
	for <alsa-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Cid6RaeM
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 577D9601F4;
	Thu, 17 Dec 2026 23:13:31 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 577D9601F4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797545621;
	bh=54KuXvvzWNPDkrzYUg/MhGz7OQnGxrrEzMwRon3qG8s=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=Cid6RaeM5A72d9Akgmth+/0FEGRPNh+LkhCrimW/HBpQc8sJpwTIdluvxfm1wn751
	 DPeQdUlKCo9LMlSSzpxU/6EGixTCOTvYetpWRKBHg/BCwh63KDRYLWMMgj2Qqx/1xo
	 kItyOyX3/4dyI8tvW5G4GQP6Uk9zfuyCnzKqqXFY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CAEDDF8061C; Thu, 17 Dec 2026 23:13:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7DECEF8060D;
	Thu, 17 Dec 2026 23:13:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 54B33F805A8; Thu, 17 Dec 2026 23:13:02 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797545581;
	b=ed/bnBgmUT0kP//RzGVNA4xik9lh9NMJoNZWmZrOJuxpOsrQ9ofwe70yDg/s/xgvZHVb
	 tdA9HoX+NpU57y2aRR8SWTLjVMbxV8ebLGfnTzSMPyK8HF2nNusnH4mUYZiuOoSM5jdus
	 i0FL9YqtOwAT2J+6hSPENCAVeHux2wKa2YPJRbJOdCQvpuFD9VqnDMPseEkpTUrYfrcsZ
	 uVYhxqtRtfFY5Jc0qcL3qrY8G4mv6TOqDvlYG+z4AV0Ht1VRGG3z/FvWMxVsL8UShFvbs
	 1rtUWw+sMp7I23/HItllwveJnjPakulvKXAEjKfw2d/FQ1wRa0eoSvSsWZMks82cwYQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797545581;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=54KuXvvzWNPDkrzYUg/MhGz7OQnGxrrEzMwRon3qG8s=;
	b=NNcv8mMr/JTDHjnzwferUi0Mru6+7LFM9Q+lUyIGjRxCAvXuOiCW6AJF7HsW8ui8xKAp
	 qCUfOpI3LzqOy0WUGdbGQV2sWYEmyQ9utmx/r180WDKa3ajqnChUPAqKBal15XO6xdHmx
	 UELAwN3DuykectSuxGLyq4ryWzcCfNASeprfHSQJZIdYhoBO//RxmUZ8+v7O4CPfRnUjT
	 iPLkmlIjcbzTk5xS/OlKcAYj7MDteZm6q9+fA62lzWsRIIHFCza0LiTLj2h49e5rnayVj
	 osdgY5auFcOJjdOrmXeIPJfcTUcJpt76phppE/ZG6dz1JZpGvrkMu81fQMuIG/DMtuw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 5B18DF800B5
	for <alsa-devel@alsa-project.org>; Thu, 17 Dec 2026 23:12:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5B18DF800B5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f22a2e4e467500-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/548@alsa-project.org>
References: <alsa-project/alsa-lib/pr/548@alsa-project.org>
Subject: ucm: fix endless loop in uc_mgr_get_ctl_by_name()
Date: Thu, 17 Dec 2026 23:13:02 +0100 (CET)
Message-ID-Hash: SUP3YF5M5LCINB4FR625DITBOHIRIUVP
X-Message-ID-Hash: SUP3YF5M5LCINB4FR625DITBOHIRIUVP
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SUP3YF5M5LCINB4FR625DITBOHIRIUVP/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib pull request #548 was opened from hood:

I was reading through the UCM card lookup code and noticed `uc_mgr_get_ctl_by_name()` does `continue` when `uc_mgr_get_ctl_by_card()` fails, without calling `snd_card_next()`. So it retries the same card forever and pins a core.

It's hit when a card listed by `snd_card_next()` can't be opened anymore, e.g. a USB card unplugged right in between, while `${CardNumberByName:}`, `${CardIdByName:}` or `${info-card:}` is being evaluated. The fix just skips the failed card and moves on to the next one.

I reproduced it with a small harness that fakes card 0 (shows up in `snd_card_next()`, but its ctl open fails): master never returns (~5k `open()`s/s under strace), with this patch it returns NULL right away. Builds clean with `-Wall -W`.

<details><summary>harness</summary>

Built against a static libasound so the internal symbol is reachable, with `-Wl,--wrap=open -Wl,--wrap=ioctl`.

```c
/* card 0 shows up in snd_card_next() but opening its ctl fails, like a USB
 * card unplugged in between; ${CardNumberByName:} must not spin forever */
#include "ucm_local.h"
#include <signal.h>
#include <unistd.h>
#include <fcntl.h>
#include <stdarg.h>
#include <sys/ioctl.h>
#include <sound/asound.h>
int __real_open(const char *, int, ...);
int __real_ioctl(int, unsigned long, ...);
static int fake_fd = -1;
int __wrap_open(const char *path, int flags, ...) {
	va_list ap; va_start(ap, flags); int mode = va_arg(ap, int); va_end(ap);
	if (strcmp(path, "/dev/snd/controlC0") == 0)
		return fake_fd = __real_open("/dev/null", O_RDONLY);
	return __real_open(path, flags, mode);
}
int __wrap_ioctl(int fd, unsigned long req, ...) {
	va_list ap; va_start(ap, req); void *arg = va_arg(ap, void *); va_end(ap);
	if (fd == fake_fd) {
		if (req == SNDRV_CTL_IOCTL_CARD_INFO) {
			struct snd_ctl_card_info *i = arg;
			memset(i, 0, sizeof(*i)); strcpy((char *)i->name, "Gone");
			return 0;
		}
		errno = ENODEV;
		return -1;
	}
	return __real_ioctl(fd, req, arg);
}
static void on_alarm(int s) { (void)s; static const char m[] = "HANG: uc_mgr_get_ctl_by_name() did not return in 2s\n"; write(1, m, sizeof(m) - 1); _exit(2); }
int main(void) {
	snd_use_case_mgr_t *mgr = calloc(1, sizeof(*mgr));
	INIT_LIST_HEAD(&mgr->ctl_list);
	INIT_LIST_HEAD(&mgr->variable_list);
	snd_lib_error_set_handler(NULL);
	signal(SIGALRM, on_alarm);
	alarm(2);
	struct ctl_list *l = uc_mgr_get_ctl_by_name(mgr, "Gone", 0);
	alarm(0);
	printf("uc_mgr_get_ctl_by_name returned %p\n", (void *)l);
	return 0;
}
```

```
master:     HANG: uc_mgr_get_ctl_by_name() did not return in 2s
this PR:    uc_mgr_get_ctl_by_name returned (nil)
```

</details>

Request URL   : https://github.com/alsa-project/alsa-lib/pull/548
Patch URL     : https://github.com/alsa-project/alsa-lib/pull/548.patch
Repository URL: https://github.com/alsa-project/alsa-lib
