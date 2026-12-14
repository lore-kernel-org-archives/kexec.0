Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD58606A31D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 07:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lNA9QF92;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p5iksDYg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XlC7pWX2IuGdbxApgdjhWgVkMAEoAjdb0EdWAJ+JSas=; b=lNA9QF92V5IHFlLsqVgxeSYI27
	PVZteptfIGdGRTaA1COkguwcHaNbo+Ku75gckr2IHL2M0UUG7KZXXvcoXOvw/xchqM86YmZC23ZHc
	V/mC4wzF07fMq8hJsvXjsGtet8GXJzh/Q2tmEAivfdbjqgIx9DL0Rfvy8d9RO9JzHLX2GVKZaLOcF
	7QzU/JvOedK+dZ18+CcjqQWbzdHXPNqLhjld2TVIzJftDHlOx01R9BIoIL2LGXxzKtkcHhYDllxU/
	8WuXvs95WfHP/fkv2qzDndF0EmOetn1uuR3O5xwrQV8XERiHOuiIPLy549riZhWXx/3c2Zs1nciHa
	//0dSTTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0GE-00000006PID-27yV;
	Mon, 14 Dec 2026 07:14:14 +0000
Received: from out-3.mta0.migadu.com ([2001:41d0:1004:224b::3] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0G7-00000006PHL-1iwT
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 07:14:13 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=DyNfKC05ktNzBndVnb71YBYuBqCPJbrg8tblnIjVmSA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797232441; v=1; x=1797837241;
 b=p5iksDYg6x+nVQwoXXfs6owWDud7tpOWpJ3C2USNBLj6ctU1xpofTNVOdooUBNbuR9PSLYPG
 Vz5/zZIg74IxGN+KkAXJniKX1KVyXiAg31U40Sw2nNkHnIjKwad3sxXijpGyYs3aoZl0So/FHcK
 Yuq2pAfiS79FMNsoVbf8jZ3g=
X-Envelope-To: kexec@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id ef08620fd16d9d7f;
	Mon, 14 Dec 2026 07:14:01 +0000
X-Mizu-Trace-ID: ef08620fd16d9d7f
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 15:13:53 +0800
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
Message-ID: <ax-XMbd-_PapAX4f@fedora>
References: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
 <axpkSs_EJASEZmI6@fedora>
 <axt1VfnyAg5a-4x-@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axt1VfnyAg5a-4x-@chrisdown.name>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_231410_278972_27EA1E0A 
X-CRM114-Status: GOOD (  26.26  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 at 11:00pm, Chris Down wrote:
> Hi Baoquan,
> 
> Baoquan He writes:
> >I understand this can be reproduced with some steps. BUT I don't think
> >dumping vmcore during kexec reboot is an expected functionality, I never
> >heard people use it, never heard people complain about it. I am happy
> >with one lock to only allow one to do the loading, jumping at one time.
> >I am not fan of being for a rarely used case while introducing a new lock
> >to make it perfect. If this blocks your work, or you did see a crash during
> >kexec reboot and try to debug it with vmcore dumping, please let us know.
> 
> I should be more explicit that yes, we've seen this in practice, and it is
> relatively problematic for future debugging :-)
> 
> Just as one example, since 8bd2fa086a04 ("virtio: break and reset virtio
> devices on device_shutdown()") in v6.15, virtio_balloon's free page
> reporting can run after device_shutdown() has broken its virtqueues, and
> can then hit the WARN_ON_ONCE() in virtballoon_free_page_report().

I know the .shudown() thing. Several years ago, I opened a bugzilla
ticket to request redhat qemu/kvm expert to add .shutdown() methor for
virtio devices. W/o .shutdown(), devices will be on flight during kexec
reboot and could corrupt 2nd kernel before that device's init is done.

In Redhat, I met several this kind of lacking .shutdown() issues, finally
formal declaration of kexec reboot support was withdrawn. KHO should suffer
with it too. But the corruption usually happened in 2nd kernel bootup, and
fixing it is adding .shutdown(), but not fixing kdump. I am very conservative
about this because I doubt how much we can really benefit from adding lock
or whatsoever to support vmcore dumping during kexec reboot. Adding a lot of
code and complexity to make it is not worth.

I will not add comment on this issue, while leave it to other reviewers to
decide. Thanks for your effort.

Thanks
Baoquan
> 
> Now, that was fixed in v7.3 [0]. But you can see the general class of issue
> that we lose kdump support for. This is not the only kind where we have
> trouble on shutdown, driver shutdown ops are also a common cause of issues,
> given we run so many types of hardware in the fleet, and this loses us a
> lot of debugging visibility for that.
> 
> Re: the lock, I think this can be done without a second one. kernel_kexec()
> doesn't touch the crash image, so it can hold kexec_lock in a state that a
> panic is allowed to take it from, up until machine_shutdown(). Loading,
> unloading and hotplug could then be left as they are today.
> 
> Would that be more acceptable to you?
> 
> Thanks again for your thoughts!
> 
> Chris
> 
> [0]: https://lore.kernel.org/r/20260624140846.2616797-1-den@openvz.org

