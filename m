Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02EDA606A32F
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 04:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gRHzIGAM;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pGfM9Kc9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=83fUppe3JmhLnRG89nY9zf2DcrcxP1lcFBRyxkbAbPg=; b=gRHzIGAM/6BEEqfjf3f6DFDGOL
	USQ26sF5qg12QdmwP51LbPSYnKCFxCB5pwxM7XeEfNztle5dNFRYynHgFyx3RMR/dhI+soezX2F4U
	fuLt7f7jlwU1MBjx3EJ/HLiXPWxTwfvWleVltLQwpn2+3LqcVCblT/wP6QJcnjNmfNsM2BxVJBS4U
	k+IjcfKFaUpfoxZHyH3qJ4nriCLIvtGn3W4ylO6LzL7NBvawO7J6Xql9wUVMH9RG8VDqfyshP13i5
	9YCgPLCK6ezL3M46rdNY7laQqHwChpV0KCQQaHGFqHq71f0+7LF7Jyo/tq7SVidXXLpcVDONspsxg
	vF4lflyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbro5-0000000HEOQ-3NzH;
	Fri, 11 Dec 2026 04:00:29 +0000
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbro3-0000000HENm-339X
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 04:00:29 +0000
Received: by mail-yw1-x1130.google.com with SMTP id 00721157ae682-8b5e346b658so2325717b3.3
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 20:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796961626; x=1797566426; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=83fUppe3JmhLnRG89nY9zf2DcrcxP1lcFBRyxkbAbPg=;
        b=pGfM9Kc9JbAqcd60rL+/S0WzlChLENecZCwKdkKezv/Oi/nea6uUio8JIkfkkn1/8O
         KyRfoMsi3+4QFX8LcWDYCraBFnwmTDSEsbRKa41zc5ZbYt7/NXSX8I1AvW7VhrW9vYGv
         fEJ4Wf/Eml4gN/GR0dRzEtbdfSOkfBM6X8QXc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961626; x=1797566426;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=83fUppe3JmhLnRG89nY9zf2DcrcxP1lcFBRyxkbAbPg=;
        b=g0+iRK8o3o9kBSnl5RwSRPzpw2c/5sA1DRE22rpRhk0HGAzZEB4vb/2Br9OyQWTgYz
         Rf3e9h6jbrpdXbHSUgvo3Egd4u9EyziD1hHAmW10K94khb3SJ4WAJWPJtS7zxfQl1SsP
         qM1+oRmj1ir3ASmCAdRkN9byPlWMZIb67rAbhhVN+9f+R1q8cv1ACqm8jE1ElN2gxPhS
         lTFx6/h4avDjyXuew6fnSzOL8h9h8IJZOZ6rwBgHEUAW+QkUJbt3tycs3Mx2L2vLMK+y
         H8C5r25vW0ix4Vb1Qqa9N+Rc8GWkO8/czlu6GNVatJPqaQI4jODVQNZRcKVsyGJINyu1
         QM4g==
X-Forwarded-Encrypted: i=1; AL+hErFJ67YOQdT9/szNGix3X2VKnBRlK/rFHgdJyv/jJENrGM05AvsNl9+D5I5sVD75ZfBnu5EbTA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/HNhPwivO8f6TJjRTmhtWSyxYfLXywi6pSlYF23Ps+EoFr5YJk
	8IHnMKiB1MdM2KlZ0/p6VZDsmk227u/sHO2ZqZQfNjpRENL4dUjxGk8opQUVQrwIh88=
X-Gm-Gg: AZFdTZc9tvcA4+ezZLLOUHMcgH6tQna/gZNynJr8LC83CyLDs4Xa8Jx0NYjQT+Sqam+
	4WUc0vLST4E30ifg86rIjH7Ikxeh6xYdNeZaJRqrqy6ym5JlYQCYQhlMyxzJrmO1gEtrKwKnEXK
	s+AXqcfY2lCC/6YtSFIjyCZEu2bpADFvvIOH1dJPYWLKSteXd+JZpslchEYfe/XbgrJ9QN9irnX
	+sSNrMda870DkIm1jW0q24HsSPsnWcgzKnAw5sLNot8ndOtxsRWyOYObZdmlpwbRkfxDMG07/gT
	PwuX0ObaI9SpL5jqLUWGXStBxv8KIpMEUUFoOGW9ViOGLQ2uRK97UE5JwQFHyY1wjx4sXnxT9Rg
	fdl/g82H25Z+SFTOpYag7GB0S4/A+7z0UBc5wQEq2GVVINrTakcuMVxA4k4HoHm4IUx3VQkh5kE
	roSGVe0U1oUq4HlSGOxOsJ2bWFr48RvHAEBy+p2W4PDh8h21JXKWg8AgUtHY7iDP26Dqgv9tAIX
	0ey2XJ0ElYjPkiHjV1upu12HX8bYWWwdz8q4Ghhro7O4MZgTMRmADLasMih+9qhEzDv3WR97E0S
	iHzuW+6ZsBN7nN4AMI6ayL4dQCtMn5FqB8YOi5P14yHSxD5dxoNlLqZmGuciTBjOu1wSUP9f6o7
	8rxJZbbhouMU73rk5Uy1mpZnsUg/s+viDkROtgEYaVrMDoYxEydwMAAKvmTI+l2LiFdwwJCWr9s
	WAdmCvyLXK3vXAEjhEOymGKbZPJn1BfcwYN4P8NbTx1fZ/8Ti751VUCpvLgs6MpCj5JcjpWB6j3
	Li4Xe2q2qBKfkDZuoE=
X-Received: by 2002:a05:690c:e650:20b0:8b3:47fd:a020 with SMTP id 00721157ae682-8b75ead2f8emr6705007b3.35.1796961625796;
        Thu, 10 Dec 2026 20:00:25 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb8af31sm5408497b3.19.2026.12.10.20.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:00:24 -0800 (PST)
Date: Thu, 10 Dec 2026 23:00:21 -0500
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Dave Young <ruirui.yang@linux.dev>,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, vschneid@redhat.com,
 sourabhjain@linux.ibm.com, srikar@linux.ibm.com, kernel-team@meta.com
Subject: Re: [PATCH] kexec: avoid losing kdump when panicking during a kexec
 reboot
In-Reply-To: <axpkSs_EJASEZmI6@fedora>
References: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
 <axpkSs_EJASEZmI6@fedora>
Message-ID: <axt1VfnyAg5a-4x-@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_200027_782394_B1A32045 
X-CRM114-Status: GOOD (  12.57  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Baoquan,

Baoquan He writes:
>I understand this can be reproduced with some steps. BUT I don't think
>dumping vmcore during kexec reboot is an expected functionality, I never
>heard people use it, never heard people complain about it. I am happy
>with one lock to only allow one to do the loading, jumping at one time.
>I am not fan of being for a rarely used case while introducing a new lock
>to make it perfect. If this blocks your work, or you did see a crash during
>kexec reboot and try to debug it with vmcore dumping, please let us know.

I should be more explicit that yes, we've seen this in practice, and it is
relatively problematic for future debugging :-)

Just as one example, since 8bd2fa086a04 ("virtio: break and reset virtio
devices on device_shutdown()") in v6.15, virtio_balloon's free page
reporting can run after device_shutdown() has broken its virtqueues, and
can then hit the WARN_ON_ONCE() in virtballoon_free_page_report().

Now, that was fixed in v7.3 [0]. But you can see the general class of issue
that we lose kdump support for. This is not the only kind where we have
trouble on shutdown, driver shutdown ops are also a common cause of issues,
given we run so many types of hardware in the fleet, and this loses us a
lot of debugging visibility for that.

Re: the lock, I think this can be done without a second one. kernel_kexec()
doesn't touch the crash image, so it can hold kexec_lock in a state that a
panic is allowed to take it from, up until machine_shutdown(). Loading,
unloading and hotplug could then be left as they are today.

Would that be more acceptable to you?

Thanks again for your thoughts!

Chris

[0]: https://lore.kernel.org/r/20260624140846.2616797-1-den@openvz.org

