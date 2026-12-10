Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED10606A685
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 08:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UrbGdPSs;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nW35t7sV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bN8kwIzNgUlRpF8xaXnP9TNnbrhetN0qh20nj7yTrbY=; b=UrbGdPSsPbMduelzcUtys1O/J2
	ZRp493ibDuZlY7+ayxf73FBEGh4GXhmcSkTjWGVu78fgBKftCHv5K+zyi1dhhv2Demw6c89ZjLmp5
	eDZkP/dZQYm+dCL9ZvR/rNIujbeHu5cKKeBax4XQvQyMoUwt0+2Dtju6bLjQilk0u6SPjfjeW2voc
	NVmt5BKfq1mTkDIZRiwgYm/vVnfo7C01KoBQH6EQOFAJNj6KC8w35KQHQkYHP+BkE7A0SeTbO6fV5
	1aV/b06VZM0/7bgNJSnvDOo3iHEDD7KR7DCBUJkrpJWdFbkPyzUUQ23d1AXk+HNM0g/BYJ9oCFUOt
	vLw+Zoug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZcw-0000000E9mm-2alV;
	Thu, 10 Dec 2026 08:35:46 +0000
Received: from out-164.mta0.migadu.com ([2001:41d0:1004:224b::a4] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZcs-0000000E9jQ-0MBl
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 08:35:44 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=+PG3NXIdfTc2FSHcYOaePL89Abe4iuBrrf8Ju8LN3EE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796891736; v=1; x=1797496536;
 b=nW35t7sVIWGx3x0aK//u/pSdIKQAbUY+FpD3HfJzcOVgPcrF7+RWr3KTy/ebD6fT59fHl8wk
 s+PXfUBdmg5tjIbe8r4jNZ3yrg9Bp0fcF8jbguGIbd34MOnjEkZU3Vt6UwGiWi/6RAhym01yOxE
 Jm8da23/EMq5+tyaYSIA0UsY=
X-Envelope-To: kexec@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id dd34303e25647ee0;
	Thu, 10 Dec 2026 08:35:30 +0000
X-Mizu-Trace-ID: dd34303e25647ee0
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 16:35:22 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Dave Young <ruirui.yang@linux.dev>, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, vschneid@redhat.com,
	sourabhjain@linux.ibm.com, srikar@linux.ibm.com,
	kernel-team@meta.com
Subject: Re: [PATCH] kexec: avoid losing kdump when panicking during a kexec
 reboot
Message-ID: <axpkSs_EJASEZmI6@fedora>
References: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_003542_328338_8D1EE7E7 
X-CRM114-Status: GOOD (  48.17  )
X-Spam-Score: -2.1 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On 12/09/26 at 02:10am, Chris Down wrote:
> kernel_kexec() holds kexec_lock for the whole of a kexec reboot, from
> the reboot notifiers and device_shutdown() through to machine_kexec().
> __crash_kexec() trylocks the same lock so that kexec_load() can't
> replace the crash kernel under a panic, and if that fails, it simply...
> does nothing. :-)
> 
> So the upshot of this is that any panic during a kexec reboot will skip
> kdump, even though a crash kernel is loaded and kernel_kexec() doesn't
> even touch it.
> 
> Shutdown is a relatively common place for things to go wrong, such as a
> driver oopsing in ->shutdown() with panic_on_oops set, or
> device_shutdown() hanging long enough to trip hung_task_panic. This
> issue means that, compared to a plain reboot, those that are upgraded by
> kexec lose the dump in all of these cases.
> 
> To reproduce this one can have usermodehelper_disable() sit out its 5
> second timeout and let the hung task detector panic in the meantime:

I understand this can be reproduced with some steps. BUT I don't think
dumping vmcore during kexec reboot is an expected functionality, I never
heard people use it, never heard people complain about it. I am happy
with one lock to only allow one to do the loading, jumping at one time.
I am not fan of being for a rarely used case while introducing a new lock
to make it perfect. If this blocks your work, or you did see a crash during
kexec reboot and try to debug it with vmcore dumping, please let us know.

Thanks
Baoquan

> 
>   # cmdline=$(sed 's/crashkernel=[^ ]*//' /proc/cmdline)
>   # kexec -p -s bzImage --append="$cmdline nr_cpus=1 irqpoll reset_devices"
>   # kexec -l -s bzImage --append="$cmdline"
>   # printf '#!/bin/sh\nsleep 60\n' > /tmp/slow-modprobe
>   # chmod +x /tmp/slow-modprobe
>   # echo /tmp/slow-modprobe > /proc/sys/kernel/modprobe
>   # ip link add name kh0 type nosuchkind &
>   # sysctl -w kernel.hung_task_timeout_secs=1 kernel.hung_task_panic=1
>   # kexec -e
> 
>   INFO: task kexec:101 blocked for more than 1 seconds.
>   [...]
>    __usermodehelper_disable+0xd5/0x1b0
>    kernel_restart_prepare+0x31/0x40
>    kernel_kexec+0x78/0xc0
>   [...]
>   Kernel panic - not syncing: hung_task: blocked tasks
>   CPU: 1 UID: 0 PID: 33 Comm: khungtaskd Kdump: loaded Not tainted [...]
>   [...]
>   Rebooting in 5 seconds..
> 
> Note that, with "reboot -ff" instead, the same panic will boot the
> capture kernel, which is much better.
> 
> This goes back to commit 3ab835213782 ("kexec jump"), when
> kernel_kexec() started taking kexec_lock rather than xchg()ing the image
> out.
> 
> To fix this, let's give the crash image a lock of its own,
> kexec_crash_lock, another NMI-safe atomic.
> 
> With this applied the reproducer boots the capture kernel and
> /proc/vmcore is readable. Before v6.9 __crash_kexec() was in
> kernel/kexec_core.c, so backports to 6.6 and older need doing by hand.
> 
> Fixes: 3ab835213782 ("kexec jump")
> Cc: stable@vger.kernel.org # see patch description, needs adjustments for <= 6.6
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  kernel/crash_core.c     | 12 +++++++++---
>  kernel/kexec.c          |  8 ++++++++
>  kernel/kexec_core.c     |  1 +
>  kernel/kexec_file.c     |  8 ++++++++
>  kernel/kexec_internal.h | 22 +++++++++++++++++-----
>  5 files changed, 43 insertions(+), 8 deletions(-)
> 
> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index d0bd2d0cf899..dcc5e7acac88 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -126,7 +126,7 @@ static void crash_cma_clear_pending_dma(void)
>   */
>  void __noclone __crash_kexec(struct pt_regs *regs)
>  {
> -	/* Take the kexec_lock here to prevent sys_kexec_load
> +	/* Take the kexec_crash_lock here to prevent sys_kexec_load
>  	 * running on one cpu from replacing the crash kernel
>  	 * we are using after a panic on a different cpu.
>  	 *
> @@ -134,7 +134,7 @@ void __noclone __crash_kexec(struct pt_regs *regs)
>  	 * of memory the xchg(&kexec_crash_image) would be
>  	 * sufficient.  But since I reuse the memory...
>  	 */
> -	if (kexec_trylock()) {
> +	if (kexec_crash_trylock()) {
>  		if (kexec_crash_image) {
>  			struct pt_regs fixed_regs;
>  
> @@ -144,7 +144,7 @@ void __noclone __crash_kexec(struct pt_regs *regs)
>  			crash_cma_clear_pending_dma();
>  			machine_kexec(kexec_crash_image);
>  		}
> -		kexec_unlock();
> +		kexec_crash_unlock();
>  	}
>  }
>  STACK_FRAME_NON_STANDARD(__crash_kexec);
> @@ -665,6 +665,10 @@ static void crash_handle_hotplug_event(unsigned int hp_action, unsigned int cpu,
>  		return;
>  	}
>  
> +	/* Keep a panic from using the image while it is being updated */
> +	if (!kexec_crash_trylock())
> +		goto out_kexec;
> +
>  	/* Check kdump is not loaded */
>  	if (!kexec_crash_image)
>  		goto out;
> @@ -727,6 +731,8 @@ static void crash_handle_hotplug_event(unsigned int hp_action, unsigned int cpu,
>  	/* Errors in the callback is not a reason to rollback state */
>  out:
>  	/* Release lock now that update complete */
> +	kexec_crash_unlock();
> +out_kexec:
>  	kexec_unlock();
>  	crash_hotplug_unlock();
>  }
> diff --git a/kernel/kexec.c b/kernel/kexec.c
> index 90756dc6339b..152c0c88e43c 100644
> --- a/kernel/kexec.c
> +++ b/kernel/kexec.c
> @@ -103,6 +103,12 @@ static int do_kexec_load(unsigned long entry, unsigned long nr_segments,
>  	if (!kexec_trylock())
>  		return -EBUSY;
>  
> +	/* Keep a panic from using the crash image while it is replaced */
> +	if ((flags & KEXEC_ON_CRASH) && !kexec_crash_trylock()) {
> +		kexec_unlock();
> +		return -EBUSY;
> +	}
> +
>  #ifdef CONFIG_CRASH_DUMP
>  	if (flags & KEXEC_ON_CRASH) {
>  		dest_image = &kexec_crash_image;
> @@ -174,6 +180,8 @@ out:
>  
>  	kimage_free(image);
>  out_unlock:
> +	if (flags & KEXEC_ON_CRASH)
> +		kexec_crash_unlock();
>  	kexec_unlock();
>  	return ret;
>  }
> diff --git a/kernel/kexec_core.c b/kernel/kexec_core.c
> index 9b1193099463..96c128580ff4 100644
> --- a/kernel/kexec_core.c
> +++ b/kernel/kexec_core.c
> @@ -51,6 +51,7 @@
>  #include "kexec_internal.h"
>  
>  atomic_t __kexec_lock = ATOMIC_INIT(0);
> +atomic_t __kexec_crash_lock = ATOMIC_INIT(0);
>  
>  /* Flag to indicate we are going to kexec a new kernel */
>  bool kexec_in_progress = false;
> diff --git a/kernel/kexec_file.c b/kernel/kexec_file.c
> index 23300bc4d475..5077621bdb51 100644
> --- a/kernel/kexec_file.c
> +++ b/kernel/kexec_file.c
> @@ -386,6 +386,12 @@ SYSCALL_DEFINE5(kexec_file_load, int, kernel_fd, int, initrd_fd,
>  	if (!kexec_trylock())
>  		return -EBUSY;
>  
> +	/* Keep a panic from using the crash image while it is replaced */
> +	if (image_type == KEXEC_TYPE_CRASH && !kexec_crash_trylock()) {
> +		kexec_unlock();
> +		return -EBUSY;
> +	}
> +
>  #ifdef CONFIG_CRASH_DUMP
>  	if (image_type == KEXEC_TYPE_CRASH) {
>  		dest_image = &kexec_crash_image;
> @@ -467,6 +473,8 @@ out:
>  		arch_kexec_protect_crashkres();
>  #endif
>  
> +	if (image_type == KEXEC_TYPE_CRASH)
> +		kexec_crash_unlock();
>  	kexec_unlock();
>  	kimage_free(image);
>  	return ret;
> diff --git a/kernel/kexec_internal.h b/kernel/kexec_internal.h
> index 228bb88c018b..6dcbebe8a47f 100644
> --- a/kernel/kexec_internal.h
> +++ b/kernel/kexec_internal.h
> @@ -15,11 +15,6 @@ void kimage_terminate(struct kimage *image);
>  int kimage_is_destination_range(struct kimage *image,
>  				unsigned long start, unsigned long end);
>  
> -/*
> - * Whatever is used to serialize accesses to the kexec_crash_image needs to be
> - * NMI safe, as __crash_kexec() can happen during nmi_panic(), so here we use a
> - * "simple" atomic variable that is acquired with a cmpxchg().
> - */
>  extern atomic_t __kexec_lock;
>  static inline bool kexec_trylock(void)
>  {
> @@ -31,6 +26,23 @@ static inline void kexec_unlock(void)
>  	atomic_set_release(&__kexec_lock, 0);
>  }
>  
> +/*
> + * Whatever is used to serialize accesses to the kexec_crash_image needs to be
> + * NMI safe, as __crash_kexec() can happen during nmi_panic().
> + */
> +extern atomic_t __kexec_crash_lock;
> +static inline bool kexec_crash_trylock(void)
> +{
> +	int old = 0;
> +
> +	return atomic_try_cmpxchg_acquire(&__kexec_crash_lock, &old, 1);
> +}
> +
> +static inline void kexec_crash_unlock(void)
> +{
> +	atomic_set_release(&__kexec_crash_lock, 0);
> +}
> +
>  #ifdef CONFIG_KEXEC_FILE
>  #include <linux/purgatory.h>
>  void kimage_file_post_load_cleanup(struct kimage *image);
> 
> base-commit: f37797b0fc77d9813bf935495bd5d9c025f54b9f
> -- 
> 2.56.1
> 

