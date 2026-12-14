Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F24606A31D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 11:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iDNSaNg8;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aXyqniRr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/WRkvA90l9PUwkFq259AMoGgAlhGmZbdGLvjerPLha8=; b=iDNSaNg8nZPE5N
	76nqTzBlgOvXCzivTOaNxdkSjS92TuQqam+Dw1ZZfZM5HkjYJJwABoc0QiS4qbUwNhw6/GOSq3Neg
	zrmxrTY0+WQLMkQU8NkZxgRtBi49gf0mnQsDYWqIseDfay423gAj6KV5WAq3tDHZaSJK364uEu+6t
	Mmmw1gaLedzWOQ9W6l1HNvnxUkzfT3ukY111iqai3grIDNgX5xKOAv0x9GA/hc+s1dknhOxcQRGtO
	sAJBU03AfK3EjWrZ9d8XGIhOTdK8eGM4lYDfJ6gewpleIObEdoJg14jo9G+4l4/Ul5XBp2CWQcru8
	MweObtKGc/LehSMDMDwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3tw-00000007Fji-2Rs5;
	Mon, 14 Dec 2026 11:07:28 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ti-00000007Ffj-0JyM
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 11:07:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797246434;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/WRkvA90l9PUwkFq259AMoGgAlhGmZbdGLvjerPLha8=;
	b=aXyqniRrPAdS3aXGRByiq/R8FoJ0cUXv/ZzfCSubLa+ozgjYy43aEtF3sPCU6i8GEm7us4
	4iJQb0nGK4GYfwivOPscgKdanIssEQvolw6k8EmeBBUHflvm8vDoDuzmGRx7ELyjse8mO8
	1go6eAJlJxD3UC3kZrb24HAtV3F0JWM=
X-MC-Rep: binary re single
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-663-1U_k49x1OV-273m98FkzdA-1; Mon, 14 Dec 2026 11:07:11 +0000
X-MC-Unique: 1U_k49x1OV-273m98FkzdA-1
X-Mimecast-MFC-AGG-ID: 1U_k49x1OV-273m98FkzdA_1797246430
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so4322871a91.1
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 03:07:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246430; x=1797851230;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WRkvA90l9PUwkFq259AMoGgAlhGmZbdGLvjerPLha8=;
        b=WNjdnVRrNPovxUD/LH6RzwMQfM0j/LT4j1jvdJQFN1bQm0nkCeq2STlhrNVgpaDxcK
         jT6jjZBjfIivAqlfiSD/dz4UA4rUWRB187DAVGwMmxd7F/jJmAA3LYg+Feh/LNHhpHvH
         shGWUOFh8TouBnpf/ubpFepjvfA+O+MwRSWSXwXfUGnaM3Hn2lx1HjTiquX7yol2IgEG
         5bkRRoWtEsl5F8DAkBtdertS5eAIwwn6lTKu5K6a/BJIEQe8yRKIi9tHJGyF+OzrPC4X
         EVBbePiEvc64MGjbKk9iK02JtxrLCw8BFCby/KOzuLa/+3bJqNmsQ6L5csLJMbZLLk3L
         F/xQ==
X-Forwarded-Encrypted: i=1; AL+hErETUCKOiZ9a8B0w9j9X+JM95vGrAIQyEexXYpVdtLpA0w12yDslbNL/ErPe8dtIvrD0gbifxQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uG+fuW9eqhBOVGmLhvp68rwZoKj1mI9ByGuCr3u0LRb2QVscW/9
	tVIuA3BrNM9BR3N70OqObUNdWTqgqVdCZSfmkMlSaG1V0hA/l/hLsFuPwfNChHXQhsSyCQr6sqC
	BJe6DwkPgHTND4omCEVyt4CEjKohVI8kHSaSO/PstYBFnn/Q0B4t8lq6DEjsjNw==
X-Gm-Gg: AZFdTZfVKX0TMccvGndm2iy4MZHyWUPjumJ36FL4FjHOc18za7vXahyddclYvQ+Aadp
	m+EodHxRt4tBoHsKEu3t+GDAQUe7bvMxHqbcnwPS0nleF9gpsnLxbsEvqV8qYmfXwLm/79CUlg/
	l0xcxFocSxSFYR8QL8KK80BTo9hqhCerc22ZDzWYINoH0Eu5DE77XdUT7Cc7t22ortBJlhy/b97
	+PQxLFY/TLn+iIi7pxRot7Sde7IiSfb9DoOrg9tlq1WzpZeEP3Ksxnns/ERDeM801qbizY5/S5f
	xePiIlB7l+uPGqcbYiR3Vl1RUlAmkBL26mryjSAsvPTP2tEwBMgG+8mPE03HD4D9LJ7toWeF6hu
	3JQD8FZ03qyh7qBj7SVk1q88zglXBf7BYMgRJM94HbOSlRuf+JuTbccC7pQO8r2Oquklq
X-Received: by 2002:a17:90b:39c7:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b8e05bb4c1mr5674210a91.15.1797246429892;
        Mon, 14 Dec 2026 03:07:09 -0800 (PST)
X-Received: by 2002:a17:90b:39c7:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b8e05bb4c1mr5674165a91.15.1797246429199;
        Mon, 14 Dec 2026 03:07:09 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm16773336a91.7.2026.12.14.03.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:07:08 -0800 (PST)
Message-ID: <df7380b9-2522-4300-9ea9-6b32088d71bf@redhat.com>
Date: Mon, 14 Dec 2026 16:37:03 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
To: Mike Rapoport <rppt@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
 <axrcNEq3lshrMbOR@kernel.org>
 <21d3e5f8-55c3-4c81-9df5-acfb5d21b239@redhat.com>
 <ax-yDleLBTnNRTEJ@kernel.org>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <ax-yDleLBTnNRTEJ@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jb32LPe3LMY0aJlPjgE7cAUM4dnXf8yXTp8Cq1fa6OY_1797246430
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_030714_400796_D6C70620 
X-CRM114-Status: GOOD (  21.62  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

On 14/12/26 2:38 pm, Mike Rapoport wrote:
> On Mon, Dec 14, 2026 at 01:00:06PM +0530, Mukesh Pilaniya wrote:
>> Hi Mike,
>> Thanks for reviewing, please check inline comments.
>>
>> On 10/12/26 10:37 pm, Mike Rapoport wrote:
>>> Hu Mukesh,
>>>
>>>> diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
>>>> index b7e29e4d4ad0..5b08d6785ec4 100644
>>>> --- a/kernel/Kconfig.kexec
>>>> +++ b/kernel/Kconfig.kexec
>>>> @@ -111,6 +111,21 @@ config KEXEC_IMAGE_VERIFY_SIG
>>>>  config ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
>>>>  	bool
>>>>  
>>>> +config KEXEC_ZBOOT
>>>> +	bool "Enable loading EFI zboot images with kexec_file_load() (ARM)"
>>>
>>> Does it have to be user visible option at all?
>>>
>>> And if yes, can you move it so it won't be between two bzimage
>>> configurations.
>>
>>
>> Placement fixed in v2 — KEXEC_ZBOOT is now after the
>> KEXEC_BZIMAGE_VERIFY_SIG
>> pair (kernel/Kconfig.kexec:123), no longer between
>> ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG and KEXEC_BZIMAGE_VERIFY_SIG.
> 
> Thanks!
>  
>> On visibility: I kept it as a prompted bool default y to match
>> KEXEC_IMAGE_VERIFY_SIG/KEXEC_BZIMAGE_VERIFY_SIG and to allow opt-out
>> of the decompressor selects. If you prefer it hidden, I can make it a
>> hidden bool with default y and have arch select it — please let me know
>> your preference and I'll respin.
> 
> I don't mind it visible, the question was rather why user would want to
> enable/disable this option and how much expertise they'd need to decide?
> 
Thanks for clarifying and thinking about it more, the honest
answer is that there isn't a strong reason for a user to say N.

Say Y: the host kexec'ing a distro zboot target; Without it
kexec_file_load() fails at probe with -ENOEXEC, so kdump can't load the
distro kernel.

Say N: only a custom-built kernel that knows it will only ever kexec a
raw Image. Even then it's marginal, on a normal defconfig ZLIB_INFLATE/
ZSTD_DECOMPRESS are already y via RD_GZIP/RD_ZSTD, so N saves just the
loader.

So the expertise needed for the common case is none; Y is always right
there, and I'll make the help say "If unsure, say Y" in v3.

Given that, IMHO the prompt doesn't buy much and I lean towards a
hidden bool default y if ARCH_SUPPORTS_KEXEC_ZBOOT.

>> Link to v2:
>> https://patch.msgid.link/20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com
> 
> Heh, this loops back here :)
> 
> But I see it in my inbox, just haven't got to it yet.
> 

-- 
Regards,
Mukesh Pilaniya


