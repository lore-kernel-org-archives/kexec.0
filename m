Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508E8606A31D
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 23:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ujxrelf2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a57JyAO2m/D6DPDtogNo9jg0nzfm/zDtDVlcgCnjil8=; b=ujxrelf2G92EGk
	eJ3swMwsnRyMSiRl/d/MXCvKeut+jNrJswnKZjBJ+7rxtbqKKK9bDy8QhG11gY3qoY7oCSn3PGVAg
	a1qIlsjZMqoPNsCqRZWnq6fRXqNZkotAY2u7HyOCsINjeYqxaNxb/2QPDilvLvBTxaS3gExiarakZ
	4yBDPm4qkiebz2h/Me4BZhdHoqyz6peNGfkzr4ikV8+nXSoSM4NPlkAbylE6xA9V9CcTlwj5zwcpt
	3iSOaBbmPZnV6yC8qh701zU8ApnsjgoXGqbfyly0/SWI5eEmFBlcZJaFiaXe/jy1GeU4LNJ3xpxoK
	nNb2BfpLSw5EokxgS7iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xai5D-00000007jTs-3qgl;
	Mon, 07 Dec 2026 23:25:23 +0000
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xai5B-00000007jTa-3MPt;
	Mon, 07 Dec 2026 23:25:21 +0000
Message-ID: <153ea0ef-b719-4f09-b657-82d26a15a208@infradead.org>
Date: Mon, 7 Dec 2026 15:25:21 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] Documentation: kdump: Mention that the crashkernel
 offset must be aligned
To: sashiko-reviews@lists.linux.dev, Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
References: <cover.1796675686.git.chris@chrisdown.name>
 <8f39bcdbac601d37bc939d43e62cd03588c5b10b.1796675686.git.chris@chrisdown.name>
 <sashiko-outbox-255122@kernel.org>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <sashiko-outbox-255122@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 1:12 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] docs: kernel-parameters.txt uses informal slang word cromulent
> --
> 
> commit 62bf931b9e71c1c98ec6f564be553a617564846f
> Author: Chris Down <chris@chrisdown.name>
> 
> Documentation: kdump: Mention that the crashkernel offset must be aligned
> 
> This commit updates the kdump and kernel parameter documentation to explain
> that an explicit crashkernel offset must meet architecture-specific alignment
> requirements, or reservation will fail on most architectures.
> 
>> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
>> index dce9b8f3ae980..8a41b45b1e474 100644
>> --- a/Documentation/admin-guide/kernel-parameters.txt
>> +++ b/Documentation/admin-guide/kernel-parameters.txt
>> @@ -1061,7 +1061,9 @@ Kernel parameters
>>  			upon panic. This parameter reserves the physical
>>  			memory region [offset, offset + size] for that kernel
>>  			image. If '@offset' is omitted, then a suitable offset
>> -			is selected automatically.
>> +			is selected automatically. Some architectures require
>> +			offset to be aligned, and will fail to reserve anything
>> +			if the alignment is not cromulent.
> 
> [Severity: Low]
> Should "cromulent" be replaced with plain wording such as "if it is not
> properly aligned"?  As informal slang, it may be unclear to readers of
> kernel-parameters.txt, especially non-native English speakers.

Yes.

-- 
~Randy


